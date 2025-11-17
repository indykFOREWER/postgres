# Быстрый старт (Quick Start Guide)

## Установка за 3 шага

### Вариант 1: Автоматическая установка

```bash
cd contrib/student_portfolio
chmod +x install.sh
./install.sh
```

Следуйте инструкциям на экране.

### Вариант 2: Ручная установка

#### Шаг 1: Создайте базу данных

```bash
createdb student_portfolio
```

#### Шаг 2: Установите схему

```bash
psql -d student_portfolio -f schema.sql
```

#### Шаг 3: Загрузите примеры данных (опционально)

```bash
psql -d student_portfolio -f sample_data.sql
```

## Первые запросы

### 1. Подключитесь к базе данных

```bash
psql -d student_portfolio
```

### 2. Посмотрите список студентов

```sql
SELECT * FROM students;
```

### 3. Получите полное портфолио студента

```sql
SELECT get_student_profile('550e8400-e29b-41d4-a716-446655440001'::uuid);
```

### 4. Посмотрите сводку по портфолио

```sql
SELECT * FROM v_student_portfolio;
```

## Основные операции

### Создать нового студента

```sql
INSERT INTO students (
    first_name,
    last_name,
    email,
    summary
) VALUES (
    'Ваше имя',
    'Ваша фамилия',
    'your.email@example.com',
    'Краткое описание'
) RETURNING student_id;
```

Сохраните возвращенный `student_id` для дальнейшего использования.

### Добавить образование

```sql
INSERT INTO education (
    student_id,
    institution_name,
    degree,
    field_of_study,
    start_date,
    is_current,
    gpa,
    max_gpa
) VALUES (
    'YOUR_STUDENT_ID',  -- замените на ваш student_id
    'Название университета',
    'Бакалавр',
    'Компьютерные науки',
    '2020-09-01',
    true,
    4.5,
    5.0
);
```

### Добавить проект

```sql
INSERT INTO projects (
    student_id,
    title,
    description,
    technologies,
    github_url
) VALUES (
    'YOUR_STUDENT_ID',  -- замените на ваш student_id
    'Мой проект',
    'Описание проекта',
    ARRAY['Python', 'PostgreSQL', 'React'],
    'https://github.com/username/project'
);
```

### Добавить навыки

```sql
INSERT INTO skills (
    student_id,
    skill_name,
    skill_category,
    proficiency_level,
    years_of_experience
) VALUES
    ('YOUR_STUDENT_ID', 'Python', 'Programming Languages', 'Advanced', 3.0),
    ('YOUR_STUDENT_ID', 'JavaScript', 'Programming Languages', 'Intermediate', 2.0),
    ('YOUR_STUDENT_ID', 'PostgreSQL', 'Databases', 'Advanced', 2.5);
```

### Добавить опыт работы

```sql
INSERT INTO work_experience (
    student_id,
    company_name,
    position,
    employment_type,
    start_date,
    is_current,
    description,
    responsibilities,
    technologies_used
) VALUES (
    'YOUR_STUDENT_ID',
    'Название компании',
    'Junior Developer',
    'Part-time',
    '2024-01-01',
    true,
    'Описание работы',
    ARRAY['Разработка веб-приложений', 'Code review', 'Тестирование'],
    ARRAY['React', 'Node.js', 'PostgreSQL']
);
```

## Полезные запросы

### Найти студентов по навыку

```sql
SELECT
    s.first_name,
    s.last_name,
    sk.skill_name,
    sk.proficiency_level
FROM students s
JOIN skills sk ON s.student_id = sk.student_id
WHERE sk.skill_name ILIKE '%python%';
```

### Показать все проекты студента

```sql
SELECT
    p.title,
    p.description,
    p.technologies,
    p.github_url
FROM projects p
WHERE p.student_id = 'YOUR_STUDENT_ID'
ORDER BY p.start_date DESC;
```

### Получить статистику по студенту

```sql
SELECT
    s.first_name || ' ' || s.last_name as full_name,
    (SELECT COUNT(*) FROM education WHERE student_id = s.student_id) as education_count,
    (SELECT COUNT(*) FROM work_experience WHERE student_id = s.student_id) as jobs_count,
    (SELECT COUNT(*) FROM projects WHERE student_id = s.student_id) as projects_count,
    (SELECT COUNT(*) FROM skills WHERE student_id = s.student_id) as skills_count,
    (SELECT COUNT(*) FROM certifications WHERE student_id = s.student_id) as certs_count
FROM students s
WHERE s.student_id = 'YOUR_STUDENT_ID';
```

## Интеграция с приложениями

### Node.js пример

```javascript
const { Pool } = require('pg');

const pool = new Pool({
  host: 'localhost',
  database: 'student_portfolio',
  user: 'postgres',
  password: 'your_password',
  port: 5432,
});

async function getStudentPortfolio(studentId) {
  const result = await pool.query(
    'SELECT get_student_profile($1)',
    [studentId]
  );
  return result.rows[0].get_student_profile;
}

// Использование
getStudentPortfolio('550e8400-e29b-41d4-a716-446655440001')
  .then(portfolio => console.log(JSON.stringify(portfolio, null, 2)))
  .catch(err => console.error(err));
```

### Python пример

```python
import psycopg2
import json

conn = psycopg2.connect(
    host="localhost",
    database="student_portfolio",
    user="postgres",
    password="your_password"
)

cursor = conn.cursor()
cursor.execute(
    "SELECT get_student_profile(%s)",
    ('550e8400-e29b-41d4-a716-446655440001',)
)

portfolio = cursor.fetchone()[0]
print(json.dumps(portfolio, indent=2, ensure_ascii=False))

cursor.close()
conn.close()
```

## Экспорт данных

### Экспорт в JSON

```bash
psql -d student_portfolio -t -c "SELECT get_student_profile('YOUR_STUDENT_ID')" > portfolio.json
```

### Экспорт в CSV

```bash
psql -d student_portfolio -c "\COPY (SELECT * FROM v_student_portfolio) TO 'students.csv' CSV HEADER"
```

## Следующие шаги

1. Ознакомьтесь с полной документацией в [README.md](README.md)
2. Изучите примеры данных в [sample_data.sql](sample_data.sql)
3. Посмотрите структуру таблиц в [schema.sql](schema.sql)
4. Создайте свое портфолио!

## Помощь

Если что-то не работает:

1. Проверьте, что PostgreSQL запущен: `pg_isready`
2. Проверьте подключение: `psql -d student_portfolio -c "SELECT version();"`
3. Проверьте таблицы: `psql -d student_portfolio -c "\dt"`
4. Посмотрите логи PostgreSQL

## Удаление системы

Если нужно удалить всё:

```sql
DROP DATABASE student_portfolio;
```

Или только данные:

```sql
TRUNCATE students CASCADE;
```

---

Удачи в создании вашего портфолио! 🚀
