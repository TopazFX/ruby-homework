# Стек технологій програмування — Ruby

## Інформація про студента

- **Студент:** Харина Сергій
- **Група:** КС31
- **Навчальний рік:** 2026–2027
- **Мова програмування:** Ruby

## Робота №8 — Перевірка даних користувачів

**Статус:** ✅ Виконано · [Усі роботи](https://github.com/TopazFX/ruby-homework#readme)

## Як запустити програму

```bash
ruby main.rb
```

Потрібна версія Ruby 3.1 або новіша.

Зовнішні бібліотеки не потрібні.

Програма перевіряє трьох користувачів і друкує всі помилки за полями. Для Яна виводяться одразу три проблеми з паролем.
До 21 року потрібна адреса батьків. У 21 рік це поле вже необов’язкове.

Правила повертають текст помилки або `nil`. Метод `validate` викликає кожне правило, а `validate_user` повертає Hash із масивами повідомлень.
Замикання запам’ятовує мінімальну довжину для кожного правила. Блок передає результати у Proc для друку.

Власне правило можна додати без зміни початкової конфігурації.

```ruby
require_relative "main"
rules = VALIDATORS.merge(login: [create_min_length_validator(5)])
p validate_user({ login: "abc" }, rules)[:login]
```

## Структура репозиторію

Файли гілки `hm8-user-validator`

```text
ruby-homework/
  README.md
  main.rb
```

## Про репозиторій

Кожна робота з дисципліни «Стек технологій програмування» має окрему гілку. Посилання в таблиці відкривають код і опис відповідної роботи.

## Прогрес виконання

| № | Назва роботи | Статус | Посилання |
|---|---|---|---|
| 1 | Рядки, методи та консольні ігри | ✅ Виконано | [hw1/Kharyna-Serhii](https://github.com/TopazFX/ruby-homework/tree/hw1/Kharyna-Serhii) |
| 2 | Поділ пирога з родзинками на рівні частини | ✅ Виконано | [hm2](https://github.com/TopazFX/ruby-homework/tree/hm2) |
| 3 | Судоку 4×4 | ✅ Виконано | [hm3](https://github.com/TopazFX/ruby-homework/tree/hm3) |
| 4 | Морський бій | ✅ Виконано | [hm4](https://github.com/TopazFX/ruby-homework/tree/hm4) |
| 5 | Облік витрат та імпорт із JSON | ✅ Виконано | [hm5](https://github.com/TopazFX/ruby-homework/tree/hm5) |
| 6 | Аналіз успішності студентів за даними CSV | ✅ Виконано | [hm6-student-grades](https://github.com/TopazFX/ruby-homework/tree/hm6-student-grades) |
| 7 | Обробка замовлень інтернет-магазину | ✅ Виконано | [hm7-order-processing](https://github.com/TopazFX/ruby-homework/tree/hm7-order-processing) |
| 8 | Перевірка даних користувачів | ✅ Виконано | [hm8-user-validator](https://github.com/TopazFX/ruby-homework/tree/hm8-user-validator) |
| 9 | Обробка подій у системі EventBus | ✅ Виконано | [hm9-event-bus](https://github.com/TopazFX/ruby-homework/tree/hm9-event-bus) |
| КР | Облік товарів і розрахунок загальної вартості, варіант 3 | ✅ Виконано | [kr-variant3](https://github.com/TopazFX/ruby-homework/tree/kr-variant3) |

**Позначення статусів**

- ⬜ Не розпочато
- 🚧 У процесі виконання
- ✅ Виконано
- 🔄 Потребує доопрацювання

## Додаткова інформація

Перевірити версію Ruby можна командою `ruby --version`. Для українського тексту використовуйте кодування UTF-8.

---

**Останнє оновлення:** 13.12.2026
