# Стек технологій програмування — Ruby

## Інформація про студента

- **Студент:** Харина Сергій
- **Група:** КС31
- **Навчальний рік:** 2026–2027
- **Мова програмування:** Ruby

## Про репозиторій

Тут зібрано лабораторні та практичні роботи з дисципліни «Стек технологій програмування». Кожна робота має окрему гілку з кодом та інструкціями. Посилання в таблиці відкривають відповідні гілки на GitHub.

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

## Структура репозиторію

У гілці `main` є цей README та каталог `hw1` із програмами першої роботи. Нижче наведено файли запуску відносно кореня кожної гілки.

| Гілка | Файли запуску |
|---|---|
| `hw1/Kharyna-Serhii` | [hw1/word_stats.rb](./hw1/word_stats.rb), [hw1/guess_number.rb](./hw1/guess_number.rb), [hw1/rock_paper_scissors.rb](./hw1/rock_paper_scissors.rb) |
| `hm2` | `hm1.rb` |
| `hm3` | `sudoku.rb` |
| `hm4` | `battleship/main.rb` |
| Роботи 5–9 | `main.rb` |
| `kr-variant3` | `bin/total.rb` |

## Як запустити програму

Встановіть Ruby та Git. Перевірте версію Ruby в терміналі.

```bash
ruby --version
```

Склонуйте репозиторій і перейдіть до його каталогу.

```bash
git clone https://github.com/TopazFX/ruby-homework.git
cd ruby-homework
```

Наприклад, щоб відкрити журнал оцінок, перейдіть до гілки шостої роботи й запустіть програму.

```bash
git switch hm6-student-grades
ruby main.rb
```

Для іншої роботи виберіть її гілку й укажіть шлях до файла з таблиці. Наприклад, для судоку виконайте такі команди.

```bash
git switch hm3
ruby sudoku.rb
```

## Додаткова інформація

У першій роботі кожна програма запускається окремо. Інструкції до статистики слів, гри «Вгадай число» та гри «Камінь, ножиці, папір» наведено в [README першої роботи](https://github.com/TopazFX/ruby-homework/blob/hw1/Kharyna-Serhii/README.md).

Для коректного відображення українського тексту використовуйте UTF-8.

---

**Останнє оновлення:** 13.12.2026
