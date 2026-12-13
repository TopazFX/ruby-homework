require_relative "event_bus"

bus = EventBus.new
bus.on_error { |event, error, id| puts "#{event}, підписник №#{id} — #{error.message}" }
bus.add_filter(:message, ->(text) { !text.strip.empty? })
bus.add_filter(:message, bus.create_rate_limiter(3))

bus.use(proc { |text, forward| forward.call(text.strip) })
bus.use(lambda do |text, forward|
  forward.call(text.upcase) unless text == "стоп"
end)

first = bus.subscribe(:message) { |text| puts "Повідомлення — #{text}" }
bus.subscribe(:message) { |text| raise "Тестова помилка" if text == "ПЕРШЕ" }
bus.subscribe(:message) { |text| puts "Архів — #{text}" }

bus.publish(:message, "  перше  ")
bus.unsubscribe(:message, first)
[" ", " стоп ", "друге", "третє"].each do |text|
  puts "Відхилено #{text.inspect}" unless bus.publish(:message, text)
end

puts "Статистика"
bus.stats.each { |key, count| puts "#{key} — #{count}" }
