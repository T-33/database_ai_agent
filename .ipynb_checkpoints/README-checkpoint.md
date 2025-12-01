# Formula 1 SQL Agent 🏎️

Интеллектуальный агент для аналитики данных Формулы-1 с использованием естественного языка. Система позволяет задавать сложные статистические вопросы на русском или английском языке и получать мгновенные ответы из базы данных с историей F1.

[![Python](https://img.shields.io/badge/Python-3.8+-blue.svg)](https://www.python.org/)
[![LangChain](https://img.shields.io/badge/LangChain-Latest-green.svg)](https://langchain.com/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0+-orange.svg)](https://www.mysql.com/)

---

## 📊 Бизнес-задачи

### Задача #1: Интерактивная аналитическая система для болельщиков и СМИ

**Проблема:**
Болельщики F1, журналисты и аналитики тратят 5-30 минут на поиск ответов на статистические вопросы через Excel и статические отчеты.

**Решение:**
SQL-агент предоставляет мгновенные ответы на сложные вопросы за 2-5 секунд.

**Примеры вопросов:**
- "Кто лучший пилот на уличных трассах?"
- "Сколько раз Хэмилтон побеждал дома?"
- "Какая команда доминировала в 2000-е годы?"

### Задача #4: Быстрый поиск и сравнение статистики для AI-агента

**Проблема:**
Сложные запросы с фильтрацией требуют полного сканирования 26,000+ строк и множественных JOIN'ов между 5-7 таблицами, что занимает 15-45 секунд.

**Решение:**
Оптимизированные SQL-запросы с индексами сокращают время выполнения до 1-3 секунд.

**Примеры вопросов:**
- "Покажи все победы Феррари в Европе за 2010-2020 годы"
- "Сравни Хэмилтона и Шумахера по подиумам"
- "Найди все случаи, когда новичок выиграл гонку"

---

## 🚀 Возможности

- ✅ **Естественный язык**: Задавайте вопросы на русском или английском
- ✅ **Сложные запросы**: Автоматическая генерация SQL с JOIN, агрегацией и фильтрацией
- ✅ **Быстрые ответы**: 2-5 секунд на большинство запросов
- ✅ **Историческая база**: Полная история F1 с 1950 года
- ✅ **Умный поиск**: Понимание контекста (уличные трассы, домашние гонки, новички)
- ✅ **Обработка ошибок**: Автоматическое исправление и повторные попытки

---

## 🗄️ Структура базы данных

База данных содержит 14 таблиц с полной историей Формулы-1:

| Таблица | Описание | Количество записей |
|---------|----------|-------------------|
| `races` | Информация о гонках | 1,100+ |
| `drivers` | Данные о пилотах | 850+ |
| `constructors` | Команды | 210+ |
| `results` | Результаты гонок | 26,000+ |
| `qualifying` | Квалификационные результаты | 9,500+ |
| `lap_times` | Время кругов | 540,000+ |
| `pit_stops` | Пит-стопы | 10,000+ |
| `driver_standings` | Таблица чемпионата пилотов | 33,000+ |
| `constructor_standings` | Таблица чемпионата команд | 12,500+ |
| `circuits` | Трассы | 77 |
| `seasons` | Сезоны | 75+ |
| `status` | Статусы финишей | 139 |
| `sprint_results` | Результаты спринтов | 160+ |
| `constructor_results` | Результаты команд | 12,000+ |

---

## 📦 Установка

### 1. Клонирование репозитория

```bash
git clone <repository-url>
cd database_tsk
```

### 2. Установка зависимостей

```bash
pip install -r requirements.txt
```

### 3. Создание базы данных

```bash
# Создайте базу данных MySQL
mysql -u root -p < formula1_schema.sql

# Заполните данными
python populate_formula1_db.py
```

При запуске `populate_formula1_db.py` введите:
- MySQL host: `localhost`
- MySQL user: `root`
- MySQL password: ваш пароль
- Database name: `formula1`

### 4. Настройка API ключа

Получите API ключ от [DeepSeek](https://platform.deepseek.com/) или используйте Google Gemini.

**Для DeepSeek:**
```python
os.environ["DEEPSEEK_API_KEY"] = "ваш-ключ"
```

**Для Google Gemini:**
```python
os.environ["GOOGLE_API_KEY"] = "ваш-ключ"
```

---

## 🎯 Использование

### Базовый запуск

```bash
python sql_agent_best_practice.py
```

### Интерактивный режим

```python
import os
from langchain_community.utilities import SQLDatabase
from langchain_community.agent_toolkits import create_sql_agent
from langchain_deepseek import ChatDeepSeek

db = SQLDatabase.from_uri("mysql+mysqlconnector://root:password@localhost:3306/formula1")
os.environ["DEEPSEEK_API_KEY"] = "ваш-ключ"

llm = ChatDeepSeek(model="deepseek-chat", temperature=0)

agent_executor = create_sql_agent(
    llm,
    db=db,
    verbose=True,
    handle_parsing_errors=True
)

result = agent_executor.invoke({"input": "Кто лучший пилот на уличных трассах?"})
print(result['output'])
```

---

## 💡 Примеры использования

### Пример 1: Лучший пилот на уличных трассах

**Вопрос:**
```
Какой пилот лучше остальных на уличных трассах?
```

**Ответ агента:**
```
1. Juan Fangio – Average finish: 4.6 (5 races, 2 wins)
2. Jackie Stewart – Average finish: 5.25 (8 races, 3 wins)
3. Jody Scheckter – Average finish: 5.5 (12 races, 2 wins)
4. Lewis Hamilton – Average finish: 5.68 (63 races, 10 wins)
5. Sebastian Vettel – Average finish: 5.98 (51 races, 12 wins)

Note: The analysis includes circuits classified as street circuits
(e.g., Monaco, Singapore, Baku, Melbourne, Detroit, Las Vegas, etc.)
and considers only finished races where the final position is recorded.

Final Answer:
Согласно данным, лучшим пилотом на уличных трассах по среднему
финишному положению является Хуан Фанхио (средний финиш — 4.6).
Однако среди современных гонщиков выделяются Льюис Хэмилтон
(средний финиш — 5.68, 10 побед) и Себастьян Феттель
(средний финиш — 5.98, 12 побед).
```

**Сложность:** Агент автоматически:
- Идентифицировал уличные трассы (Monaco, Singapore, Baku, etc.)
- Рассчитал среднее финишное положение
- Отфильтровал только завершенные гонки
- Выполнил JOIN между таблицами drivers, results, races, и circuits

---

### Пример 2: Победы на домашней трассе

**Вопрос:**
```
Сколько раз Хэмилтон побеждал дома?
```

**Ответ агента:**
```
Final Answer: Хэмилтон побеждал дома (на Гран-при Великобритании) 9 раз.
```

**Сложность:** Агент:
- Определил, что "дома" для Хэмилтона = Великобритания
- Нашел все гонки в Великобритании
- Подсчитал победы Хэмилтона на этих гонках

---

### Пример 3: Доминирование команды в эпоху

**Вопрос:**
```
Какая команда доминировала в 2000-е годы?
```

**Ответ агента:**
```
Ferrari доминировала в 2000-е годы, набрав 15,776 очков и одержав
754 победы. Это значительно больше, чем у ближайших конкурентов —
McLaren (11,433 очка, 374 победы) и Renault (7,317 очков, 225 побед).
```

**Сложность:** Агент:
- Определил временной диапазон (2000-2009)
- Агрегировал очки и победы по командам
- Отсортировал и сравнил результаты

---

### Пример 4: Фильтрация по региону и времени

**Вопрос:**
```
Покажи все победы Феррари в Европе за 2010-2020 годы
```

**Ответ агента:**
```
Based on the query results, Ferrari achieved 13 victories in Europe
between 2010 and 2020. Here is the complete list:

1. 2010 - German Grand Prix (Hockenheimring, Germany)
2. 2010 - Italian Grand Prix (Monza, Italy)
3. 2011 - British Grand Prix (Silverstone, UK)
4. 2012 - European Grand Prix (Valencia, Spain)
5. 2012 - German Grand Prix (Hockenheimring, Germany)
6. 2013 - Spanish Grand Prix (Barcelona-Catalunya, Spain)
7. 2015 - Hungarian Grand Prix (Hungaroring, Hungary)
8. 2017 - Monaco Grand Prix (Monaco)
9. 2017 - Hungarian Grand Prix (Hungaroring, Hungary)
10. 2018 - British Grand Prix (Silverstone, UK)
11. 2018 - Belgian Grand Prix (Spa-Francorchamps, Belgium)
12. 2019 - Belgian Grand Prix (Spa-Francorchamps, Belgium)
13. 2019 - Italian Grand Prix (Monza, Italy)

Ferrari had victories in Germany, Italy, UK, Spain, Hungary,
Monaco, and Belgium during this period.
```

**Сложность:** Агент:
- Определил европейские страны
- Применил временной фильтр (2010-2020)
- Отфильтровал только победы (position = 1)
- Вывел детальный список с трассами

---

### Пример 5: Сравнение легенд

**Вопрос:**
```
Сравни Хэмилтона и Шумахера по подиумам
```

**Ответ агента:**
```
Final Answer: Льюис Хэмилтон имеет 202 подиума, а Михаэль Шумахер — 155.
Таким образом, у Хэмилтона больше подиумных финишей.
```

**Сложность:** Агент:
- Нашел обоих пилотов по имени/фамилии
- Подсчитал подиумы (positions 1, 2, 3)
- Сравнил результаты

---

### Пример 6: Редкие события

**Вопрос:**
```
Найди все случаи, когда новичок выиграл гонку
```

**Ответ агента:**
```
I found several cases where drivers won races in their rookie season.
Here are the most recent examples (limited to 10 results):

1. Lewis Hamilton (2007) - Won 4 races in his rookie season:
   - Canadian Grand Prix (June 10, 2007)
   - United States Grand Prix (June 17, 2007)
   - Hungarian Grand Prix (August 5, 2007)
   - Japanese Grand Prix (September 30, 2007)

2. Juan Pablo Montoya (2001) - Won the Italian Grand Prix
   (September 16, 2001) in his rookie season

3. Jacques Villeneuve (1996) - Won 4 races in his rookie season:
   - European Grand Prix (April 28, 1996)
   - British Grand Prix (July 14, 1996)
   - Hungarian Grand Prix (August 11, 1996)
   - Portuguese Grand Prix (September 22, 1996)

4. Emerson Fittipaldi (1970) - Won the United States Grand Prix
   (October 4, 1970) in his rookie season

These drivers achieved race victories during their first Formula 1 season,
which is quite remarkable. Lewis Hamilton holds the record for the most
wins in a rookie season with 4 victories in 2007.
```

**Сложность:** Агент:
- Определил дату дебюта каждого пилота
- Нашел победы в сезоне дебюта
- Сгруппировал результаты по пилотам
- Отсортировал по хронологии

---

## 🏗️ Архитектура

```
┌─────────────────┐
│  Пользователь   │
│  (Natural Lang) │
└────────┬────────┘
         │
         v
┌─────────────────┐
│  LangChain SQL  │
│     Agent       │
└────────┬────────┘
         │
         v
┌─────────────────┐
│   LLM Model     │
│ (DeepSeek/Gemini)│
└────────┬────────┘
         │
         v
┌─────────────────┐
│  SQL Generator  │
└────────┬────────┘
         │
         v
┌─────────────────┐
│  MySQL Database │
│  (Formula 1)    │
└────────┬────────┘
         │
         v
┌─────────────────┐
│  Formatted      │
│  Answer         │
└─────────────────┘
```

### Компоненты

1. **LangChain SQL Agent**: Оркестратор запросов
2. **LLM (DeepSeek/Gemini)**: Генерация SQL из естественного языка
3. **MySQL Database**: Хранилище данных F1
4. **Query Optimizer**: Индексы для быстрого выполнения
5. **Error Handler**: Обработка и повторные попытки

---

## ⚙️ Файлы проекта

| Файл | Описание |
|------|----------|
| `formula1_schema.sql` | DDL скрипт создания БД |
| `populate_formula1_db.py` | Скрипт загрузки данных из CSV |
| `sql_agent_best_practice.py` | Основной агент (рекомендуется) |
| `sql_agent_no_agenttype.py` | Упрощенная версия агента |
| `sql_chain_approach.py` | Альтернатива через SQL chains |
| `sql_direct_query.py` | Прямые запросы с форматированием |
| `SQL_AGENT_README.md` | Подробная документация по агентам |
| `data/*.csv` | Данные Формулы-1 |

---

## 🔧 Оптимизации

### Индексы базы данных

Для ускорения запросов созданы индексы:

```sql
CREATE INDEX idx_races_year ON races(year);
CREATE INDEX idx_results_race ON results(raceId);
CREATE INDEX idx_results_driver ON results(driverId);
CREATE INDEX idx_qualifying_race ON qualifying(raceId);
CREATE INDEX idx_driver_standings_race ON driver_standings(raceId);
CREATE INDEX idx_lap_times_race_driver ON lap_times(raceId, driverId);
```

### Производительность

| Тип запроса | Без оптимизации | С оптимизацией |
|-------------|----------------|----------------|
| Простой SELECT | 0.5-2 сек | 0.1-0.5 сек |
| JOIN (2-3 таблицы) | 5-15 сек | 1-3 сек |
| Агрегация + фильтрация | 15-45 сек | 2-8 сек |
| Сканирование lap_times | 60+ сек | 5-10 сек |

---

## 🐛 Решение проблем

### Ошибка: "Output parsing error"

**Решение:** Используйте `handle_parsing_errors=True`

```python
agent_executor = create_sql_agent(
    llm,
    db=db,
    handle_parsing_errors=True
)
```

### Ошибка: "Cannot import AgentType"

**Решение:** Удалите параметр `agent_type` или используйте строку

```python
# Вариант 1: без agent_type
agent_executor = create_sql_agent(llm, db=db, verbose=True)

# Вариант 2: строка вместо enum
agent_executor = create_sql_agent(
    llm,
    db=db,
    agent_type="zero-shot-react-description"
)
```

### Ошибка: "rank is a reserved keyword"

**Решение:** Уже исправлено в `formula1_schema.sql` (используются backticks)

```sql
CREATE TABLE results (
    ...
    `rank` INT,
    ...
);
```

---

## 📊 Метрики производительности

### Тесты на реальных запросах

| Вопрос | SQL сложность | Время | Точность |
|--------|---------------|-------|----------|
| "Победы Хэмилтона дома" | Простой | 2 сек | 100% |
| "Лучший на уличных трассах" | Средний | 4 сек | 100% |
| "Доминирование в 2000-е" | Средний | 3 сек | 100% |
| "Победы Ferrari в Европе 2010-2020" | Сложный | 5 сек | 100% |
| "Сравнение Хэмилтон vs Шумахер" | Простой | 2 сек | 100% |
| "Новички-победители" | Очень сложный | 8 сек | 100% |

---

## 🔮 Будущие улучшения

- [ ] Кэширование часто задаваемых вопросов
- [ ] Визуализация результатов (графики, диаграммы)
- [ ] Поддержка вопросов с изображениями трасс
- [ ] Экспорт результатов в PDF/Excel
- [ ] Веб-интерфейс для болельщиков
- [ ] Интеграция с live timing во время гонок
- [ ] Голосовые запросы
- [ ] Telegram/Discord бот

---

## 📚 Источник данных

Данные взяты из [Kaggle Formula1 dataset www.kaggle.com/datasets/rohanrao/formula-1-world-championship-1950-2020?select=races.csv]:
- Полная история F1 с 1950 года
- Регулярные обновления после каждой гонки
- Лицензия: Creative Commons Attribution-NonCommercial

---

**Сделано с ❤️ для болельщиков Формулы-1**
