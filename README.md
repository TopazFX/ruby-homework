# Стек технологій програмування — Ruby

## Інформація про студента

- **Студент:** Харина Сергій
- **Група:** КС31
- **Навчальний рік:** 2026–2027
- **Мова програмування:** Ruby

## Робота №6 — Аналіз успішності студентів за даними CSV

**Статус:** ✅ Виконано · [Усі роботи](https://github.com/TopazFX/ruby-homework#readme)

## Як запустити програму

```bash
ruby main.rb
```

Потрібні Ruby 3.1+ і бібліотека CSV.
У `grades.csv` є шість прикладів. Для окремого журналу виконайте `ruby main.rb class.csv`.

Пункт 1 показує номери записів. Пункт 2 шукає за частиною імені без урахування регістру.
Пункт 3 показує середні бали студентів і предметів та всіх лідерів за обома крайніми значеннями.
Пункти 4–6 одразу записують зміни в CSV. Для видалення введіть «так».
Пункт 7 створює `report.txt` біля журналу. Для виходу введіть 0.

Формат CSV — UTF-8 із заголовком `name,subject,grade`. Оцінка має бути цілим числом від 0 до 100.
Файл лише із заголовком означає порожній журнал. Пошкоджений файл програма залишає без змін.

## Структура репозиторію

Файли гілки `hm6-student-grades`

```text
ruby-homework/
  README.md
  grades.csv
  grades.rb
  main.rb
  report.txt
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
