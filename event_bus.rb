class EventBus
  def initialize
    @subscriptions = Hash.new { |hash, event| hash[event] = {} }
    @filters = Hash.new { |hash, event| hash[event] = [] }
    @middleware = []
    @next_id = 0
    @counts = { published: 0, successful: 0, errors: 0, rejected: 0 }
    @on_error = proc { |event, error, id| warn "#{event} ##{id} — #{error.message}" }
  end

  def subscribe(event, &block)
    raise ArgumentError, "Потрібен обробник" unless block

    @next_id += 1
    @subscriptions[event][@next_id] = block
    @next_id
  end

  def unsubscribe(event, id)
    !@subscriptions[event].delete(id).nil?
  end

  def use(middleware)
    @middleware << middleware
  end

  def add_filter(event, predicate)
    @filters[event] << predicate
  end

  def on_error(&block)
    raise ArgumentError, "Потрібен обробник помилок" unless block

    @on_error = block
  end

  def create_rate_limiter(limit)
    raise ArgumentError, "Некоректний ліміт" unless limit.is_a?(Integer) && limit >= 0

    remaining = limit
    lambda do |_payload|
      next false if remaining.zero?

      remaining -= 1
      true
    end
  end

  def publish(event, payload)
    delivered = false
    dispatch = lambda do |data|
      next if delivered

      delivered = true
      @counts[:published] += 1
      notify(event, data)
    end
    if @filters[event].all? { |filter| filter.call(payload) }
      pipeline = @middleware.reverse_each.reduce(dispatch) do |next_handler, middleware|
        ->(data) { middleware.call(data, next_handler) }
      end
      pipeline.call(payload)
    end
    @counts[:rejected] += 1 unless delivered
    delivered
  end

  def stats
    @counts.to_h { |metric, value| [metric, value] }
  end

  private

  def notify(event, data)
    @subscriptions[event].to_a.each do |id, handler|
      handler.call(data)
      @counts[:successful] += 1
    rescue StandardError => e
      @counts[:errors] += 1
      report_error(event, e, id)
    end
  end

  def report_error(event, error, id)
    @on_error.call(event, error, id)
  rescue StandardError => e
    warn "Помилка під час обробки винятку — #{e.message}"
  end
end
