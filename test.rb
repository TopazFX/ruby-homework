require_relative "event_bus"

bus = EventBus.new
log = []
bus.use(proc { |data, forward| forward.call(data + "A") })
bus.use(->(data, forward) { forward.call(data + "B") unless data == "stopA" })
bus.add_filter(:test, ->(data) { !data.empty? })
bus.add_filter(:test, bus.create_rate_limiter(3))
id = bus.subscribe(:test) { |data| log << data }
bad = bus.subscribe(:test) { raise "error" }
bus.on_error { |event, e, key| log << [event, e.message, key] }
bus.subscribe(:test) { |data| log << data.downcase }
raise unless bus.publish(:test, "X")
raise unless log == ["XAB", [:test, "error", bad], "xab"]
raise unless bus.unsubscribe(:test, id) && bus.unsubscribe(:test, bad)
raise if bus.publish(:test, "") || bus.publish(:test, "stop")
raise unless bus.publish(:test, "Y") && log.last == "yab"
raise if bus.publish(:test, "Z")
raise unless bus.stats == { published: 2, successful: 3, errors: 1, rejected: 3 }
puts "Усі перевірки пройдено"
