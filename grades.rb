require "csv"
require "tempfile"

class Grades
  HEADER = %w[name subject grade].freeze
  attr_reader :rows

  def initialize(path)
    @path = path
    @rows = []
    return unless File.exist?(path)

    data = CSV.read(path, encoding: "bom|utf-8")
    raise ArgumentError, "Порожній файл" if data.empty?
    raise ArgumentError, "Очікується заголовок name,subject,grade" unless data.shift == HEADER

    @rows = data.map.with_index(2) do |fields, line|
      parse(fields)
    rescue ArgumentError => e
      raise ArgumentError, "Запис #{line}: #{e.message}"
    end
  end

  def parse(fields)
    name, subject, grade = fields.map { |value| value.to_s.strip }
    unless fields.size == 3 && !name.empty? && !subject.empty?
      raise ArgumentError, "Потрібні ім’я, предмет і оцінка"
    end
    unless grade.match?(/\A[0-9]+\z/) && Integer(grade, 10).between?(0, 100)
      raise ArgumentError, "Оцінка має бути цілим числом від 0 до 100"
    end
    [name, subject, Integer(grade, 10)]
  end

  def save(new_rows)
    Tempfile.create("grades", File.dirname(@path)) do |file|
      file.set_encoding("UTF-8")
      writer = CSV.new(file)
      writer << HEADER
      new_rows.each { |row| writer << row }
      file.close
      File.rename(file.path, @path)
    end
    @rows = new_rows
  end

  def averages(column)
    rows.group_by { |row| row[column] }.transform_values do |group|
      Rational(group.sum(&:last), group.size)
    end
  end

  def report
    return "Оцінок немає" if rows.empty?

    students = averages(0)
    lines = ["Середній бал студентів"]
    students.each { |name, avg| lines << format("%s — %.2f", name, avg) }
    low, high = students.values.minmax
    { "Найвищий" => high, "Найнижчий" => low }.each do |label, value|
      names = students.select { |_, avg| avg == value }.keys
      lines << format("%s бал — %.2f (%s)", label, value, names.join(", "))
    end
    lines << "Середній бал за предметами"
    averages(1).each { |subject, avg| lines << format("%s — %.2f", subject, avg) }
    lines.join("\n")
  end
end
