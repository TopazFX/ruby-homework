# frozen_string_literal: true

LARGE_ORDER = ->(order) { order[:amount] > 1000 ? 10 : 0 }
BOOKS = ->(order) { order[:category] == "books" ? 5 : 0 }
ELECTRONICS = ->(order) { order[:category] == "electronics" ? 15 : 0 }

def filter_orders(orders, &condition)
  orders.select(&condition)
end

def apply_discount(order, rule)
  percent = rule.call(order)
  amount = (order.fetch(:amount).to_s.to_r * (100 - percent) / 100).round(2)
  order.merge(amount: amount.to_f)
end

def process_orders(orders, operation)
  orders.each(&operation)
end

def statistics(orders)
  paid = filter_orders(orders) { |order| order[:status] == "paid" }
  total = paid.map { |order| order[:amount].to_s.to_r }.reduce(0, :+)
  { count: orders.size, paid: paid.size, total: total.to_f,
    average: paid.empty? ? 0 : (total / paid.size).round(2).to_f }
end

if $PROGRAM_NAME == __FILE__
  orders = [
    { id: 1, customer: "Олена", amount: 1200, status: "paid", category: "clothing" },
    { id: 2, customer: "Ігор", amount: 450, status: "pending", category: "books" },
    { id: 3, customer: "Марія", amount: 2500, status: "paid", category: "electronics" },
    { id: 4, customer: "Іван", amount: 1000, status: "cancelled", category: "books" }
  ].each(&:freeze).freeze

  print_order = proc do |order|
    puts format("#%d | %s | %s | %s | %.2f грн", *order.values_at(:id, :customer, :status, :category, :amount))
  end
  puts "Усі замовлення"
  process_orders(orders, print_order)
  puts "\nОплачені замовлення"
  process_orders(filter_orders(orders) { |o| o[:status] == "paid" }, print_order)

  { "Понад 1000 грн" => LARGE_ORDER, "Книги" => BOOKS, "Електроніка" => ELECTRONICS }.each do |label, rule|
    puts "\n#{label} — ціни зі знижкою"
    eligible = filter_orders(orders) { |o| rule.call(o).positive? }
    process_orders(eligible.map { |o| apply_discount(o, rule) }, print_order)
  end

  stats = statistics(orders)
  puts "\nЗамовлень — #{stats[:count]}, оплачено — #{stats[:paid]}"
  puts format("Сума оплачених — %.2f грн, середня вартість — %.2f грн", stats[:total], stats[:average])
end
