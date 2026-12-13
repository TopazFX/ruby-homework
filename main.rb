# frozen_string_literal: true

def create_min_length_validator(length)
  lambda do |value|
    "Потрібно щонайменше #{length} символів" unless value.is_a?(String) && value.length >= length
  end
end

EMAIL = ->(v) { "Некоректний email" unless v.is_a?(String) && v.match?(/\A[^\s@]+@[^\s@.]+(?:\.[^\s@.]+)+\z/) }
VALIDATORS = {
  name: [
    create_min_length_validator(3),
    ->(v) { "Ім’я має містити до 30 символів" if v.is_a?(String) && v.length > 30 }
  ],
  age: [->(v) { "Вік має бути цілим числом від 18 до 100" unless v.is_a?(Integer) && v.between?(18, 100) }],
  email: [EMAIL],
  password: [
    create_min_length_validator(8),
    ->(v) { "Додайте цифру" unless v.to_s.match?(/\d/) },
    ->(v) { "Додайте велику літеру" unless v.to_s.match?(/\p{Lu}/) }
  ]
}.freeze

def validate(value, rules)
  rules.filter_map { |rule| rule.call(value) }
end

def validate_user(user, validators)
  errors = validators.to_h { |field, rules| [field, validate(user[field], rules)] }
  if user[:age].is_a?(Integer) && user[:age] < 21
    errors[:parent_email] ||= []
    if user[:parent_email].to_s.strip.empty?
      errors[:parent_email] << "Для користувачів до 21 року потрібна адреса батьків"
    elsif !validators.key?(:parent_email)
      errors[:parent_email] = validate(user[:parent_email], [EMAIL])
    end
  end
  errors
end

def process_users(users)
  users.each { |user| yield user }
end

if $PROGRAM_NAME == __FILE__
  users = [
    { name: "Олена", age: 21, email: "olena@example.org", password: "Example1" },
    { name: "Ян", age: 17, email: "yan@", password: "abc" },
    { name: "Анна", age: 19, email: "anna@example.org", password: "Приклад2", parent_email: "family@example.org" }
  ].each(&:freeze).freeze

  print_errors = proc do |errors|
    problems = errors.reject { |_, messages| messages.empty? }
    puts "Перевірку пройдено" if problems.empty?
    problems.each { |field, messages| puts "  #{field} — #{messages.join(', ')}" }
  end

  process_users(users) do |user|
    puts user[:name]
    print_errors.call(validate_user(user, VALIDATORS))
  end
end
