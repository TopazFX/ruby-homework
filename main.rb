require_relative "grades"

def ask(label)
  print "#{label} > "
  value = STDIN.gets
  exit if value.nil?
  value.strip
end

def display(rows, search = "")
  puts "№ | Ім’я | Предмет | Оцінка"
  found = false
  rows.each_with_index do |row, i|
    next unless row.first.downcase.include?(search.downcase)

    puts [i + 1, *row].join(" | ")
    found = true
  end
  puts "Записів немає" unless found
end

def change(book, command)
  rows = book.rows.dup
  if command != "4"
    display(rows)
    return if rows.empty?

    number = ask("№ запису")
    unless number.match?(/\A\d+\z/) && Integer(number, 10).between?(1, rows.size)
      raise ArgumentError, "Немає запису з таким номером"
    end
    index = Integer(number, 10) - 1
  end
  case command
  when "4" then rows << book.parse([ask("Ім’я"), ask("Предмет"), ask("Оцінка")])
  when "5" then rows[index] = book.parse([*rows[index].first(2), ask("Нова оцінка")])
  when "6"
    return unless ask("Видалити запис? (так/ні)").downcase == "так"

    rows.delete_at(index)
  end
  book.save(rows)
  puts "Зміни збережено"
end

path = File.expand_path(ARGV.first || File.join(__dir__, "grades.csv"))
begin
  warn "Файл відсутній. Його буде створено після додавання оцінки." unless File.exist?(path)
  book = Grades.new(path)
rescue CSV::MalformedCSVError, ArgumentError, SystemCallError, EncodingError => e
  abort "Не вдалося прочитати журнал. #{e.message}"
end

loop do
  puts "\n1 Список   2 Пошук   3 Статистика   4 Додати   5 Редагувати   6 Видалити   7 Звіт   0 Вихід"
  command = ask("Вибір")
  case command
  when "1" then display(book.rows)
  when "2" then display(book.rows, ask("Ім’я або його частина"))
  when "3" then puts book.report
  when "4", "5", "6" then change(book, command)
  when "7"
    target = File.join(File.dirname(path), "report.txt")
    raise ArgumentError, "Файл даних збігається зі звітом" if File.identical?(path, target)

    File.write(target, book.report + "\n", encoding: "UTF-8")
    puts "Звіт збережено у #{target}"
  when "0" then break
  else puts "Невідома команда"
  end
rescue ArgumentError, SystemCallError, IOError, EncodingError => e
  warn "Помилка. #{e.message}"
end
