# Система Портфолио Студента (Student Portfolio System)

Полнофункциональная система управления портфолио студентов для поступления на работу, построенная на PostgreSQL.

## Описание

Эта система предоставляет комплексное решение для хранения и управления информацией о студенческом портфолио, включая:

- Личную информацию студента
- Образование и академические достижения
- Опыт работы и стажировки
- Портфолио проектов
- Технические и профессиональные навыки
- Сертификаты и курсы
- Языковые навыки
- Профессиональные рекомендации

## Основные возможности

### 1. Управление студентами
- Хранение полной контактной информации
- Ссылки на социальные сети (LinkedIn, GitHub, Portfolio)
- Резюме и карьерные цели
- Автоматические временные метки

### 2. Образование
- Множественные записи об образовании
- Поддержка текущего обучения
- GPA tracking
- Академические достижения

### 3. Опыт работы
- Различные типы занятости (Full-time, Part-time, Internship, Contract, Freelance, Volunteer)
- Детальное описание обязанностей и достижений
- Использованные технологии
- Временные рамки с поддержкой текущей работы

### 4. Проекты
- Подробное описание проектов
- Множественные ссылки (GitHub, Demo, Документация)
- Список технологий с поддержкой массивов
- Ключевые функции и решенные проблемы
- Галерея изображений проектов

### 5. Навыки
- Категоризация навыков
- Уровни владения (Beginner, Intermediate, Advanced, Expert)
- Отслеживание опыта в годах
- Уникальность навыков для каждого студента

### 6. Сертификаты
- Информация об издателе
- Даты выдачи и истечения
- Credential ID и ссылки для верификации
- Полученные навыки

### 7. Языки
- Уровни владения (Elementary, Limited Working, Professional Working, Full Professional, Native)
- Обозначение родных языков

### 8. Рекомендации
- Контактная информация рекомендателей
- Должность и компания
- Тип отношений

## Структура базы данных

### Основные таблицы

```
students
├── student_id (UUID, PK)
├── first_name, last_name, middle_name
├── email (unique), phone
├── address, city, country, postal_code
├── social_links (linkedin, github, portfolio)
├── summary, career_objective
└── timestamps

education
├── education_id (UUID, PK)
├── student_id (FK → students)
├── institution_name, degree, field_of_study
├── dates (start_date, end_date, is_current)
├── gpa, max_gpa
└── achievements (array)

work_experience
├── experience_id (UUID, PK)
├── student_id (FK → students)
├── company_name, position, employment_type
├── dates (start_date, end_date, is_current)
├── description
├── responsibilities (array)
├── achievements (array)
└── technologies_used (array)

projects
├── project_id (UUID, PK)
├── student_id (FK → students)
├── title, description, project_type
├── dates (start_date, end_date, is_ongoing)
├── urls (project, github, demo)
├── technologies (array)
├── role, team_size
├── key_features (array)
└── challenges_solved (array)

skills
├── skill_id (UUID, PK)
├── student_id (FK → students)
├── skill_name, skill_category
├── proficiency_level
└── years_of_experience

certifications
├── certification_id (UUID, PK)
├── student_id (FK → students)
├── title, issuing_organization
├── dates (issue_date, expiration_date)
├── credential_id, credential_url
└── skills_gained (array)

languages
├── language_id (UUID, PK)
├── student_id (FK → students)
├── language_name
├── proficiency_level
└── is_native

references
├── reference_id (UUID, PK)
├── student_id (FK → students)
├── name, position, company
├── email, phone
└── relationship
```

## Установка и использование

### Предварительные требования

- PostgreSQL 12 или выше
- Расширение uuid-ossp

### Шаг 1: Создание базы данных

```sql
CREATE DATABASE student_portfolio;
\c student_portfolio
```

### Шаг 2: Запуск схемы

```bash
psql -d student_portfolio -f schema.sql
```

### Шаг 3: Загрузка примеров данных (опционально)

```bash
psql -d student_portfolio -f sample_data.sql
```

## Примеры использования

### 1. Получить полное портфолио студента

```sql
SELECT get_student_profile('550e8400-e29b-41d4-a716-446655440001'::uuid);
```

Эта функция возвращает полный профиль студента в формате JSON, включая все связанные данные.

### 2. Просмотр сводки по всем студентам

```sql
SELECT * FROM v_student_portfolio
ORDER BY created_at DESC;
```

### 3. Поиск студентов по навыкам

```sql
SELECT DISTINCT
    s.first_name,
    s.last_name,
    s.email,
    sk.skill_name,
    sk.proficiency_level
FROM students s
JOIN skills sk ON s.student_id = sk.student_id
WHERE sk.skill_name ILIKE '%React%'
ORDER BY sk.proficiency_level DESC;
```

### 4. Найти студентов с наибольшим количеством проектов

```sql
SELECT
    s.first_name,
    s.last_name,
    COUNT(p.project_id) as project_count
FROM students s
LEFT JOIN projects p ON s.student_id = p.student_id
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY project_count DESC;
```

### 5. Поиск студентов по сертификатам

```sql
SELECT
    s.first_name,
    s.last_name,
    c.title,
    c.issuing_organization,
    c.issue_date
FROM students s
JOIN certifications c ON s.student_id = c.student_id
WHERE c.title ILIKE '%AWS%'
   OR c.title ILIKE '%TensorFlow%'
ORDER BY c.issue_date DESC;
```

### 6. Добавление нового студента

```sql
INSERT INTO students (
    first_name,
    last_name,
    email,
    phone,
    summary
) VALUES (
    'Александр',
    'Иванов',
    'alexander.ivanov@email.com',
    '+7-999-888-7766',
    'Мотивированный студент с интересом к backend разработке'
) RETURNING student_id;
```

### 7. Добавление проекта для студента

```sql
INSERT INTO projects (
    student_id,
    title,
    description,
    technologies,
    github_url,
    demo_url
) VALUES (
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'Blog Platform',
    'Современная платформа для блоггинга с markdown поддержкой',
    ARRAY['Next.js', 'TypeScript', 'PostgreSQL', 'Prisma'],
    'https://github.com/username/blog-platform',
    'https://blog-platform-demo.vercel.app'
);
```

### 8. Добавление навыков

```sql
INSERT INTO skills (
    student_id,
    skill_name,
    skill_category,
    proficiency_level,
    years_of_experience
) VALUES
    ('550e8400-e29b-41d4-a716-446655440001'::uuid, 'GraphQL', 'Backend Technologies', 'Intermediate', 1.5),
    ('550e8400-e29b-41d4-a716-446655440001'::uuid, 'Next.js', 'Frontend Frameworks', 'Advanced', 2.0);
```

### 9. Найти студентов с опытом работы в определенной компании

```sql
SELECT DISTINCT
    s.first_name,
    s.last_name,
    s.email,
    w.company_name,
    w.position,
    w.start_date,
    w.end_date
FROM students s
JOIN work_experience w ON s.student_id = w.student_id
WHERE w.company_name ILIKE '%Яндекс%'
ORDER BY w.start_date DESC;
```

### 10. Получить студентов, владеющих несколькими языками

```sql
SELECT
    s.first_name,
    s.last_name,
    COUNT(l.language_id) as language_count,
    array_agg(l.language_name) as languages
FROM students s
JOIN languages l ON s.student_id = l.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(l.language_id) >= 2
ORDER BY language_count DESC;
```

## Дополнительные возможности

### Автоматические триггеры

Система включает автоматические триггеры для обновления поля `updated_at` во всех основных таблицах при каждом изменении записи.

### Валидация данных

- Email валидация через CHECK constraints
- Валидация дат (end_date >= start_date)
- Валидация GPA (0 <= gpa <= max_gpa)
- Валидация типов занятости
- Валидация уровней владения навыками и языками

### Индексы

Система включает оптимизированные индексы для:
- Быстрого поиска по email
- Эффективных JOIN операций
- GIN индекс для поиска по массивам технологий
- Индексы по датам для временных запросов

## API интеграция

Полученные JSON данные из функции `get_student_profile()` можно легко интегрировать с:

- REST API (Express.js, FastAPI, Django)
- GraphQL сервисы
- Frontend приложения (React, Vue, Angular)
- Мобильные приложения
- PDF генераторы резюме

## Примеры использования в приложениях

### Node.js / Express.js

```javascript
const { Pool } = require('pg');
const pool = new Pool({
  connectionString: process.env.DATABASE_URL
});

app.get('/api/students/:id/portfolio', async (req, res) => {
  try {
    const { id } = req.params;
    const result = await pool.query(
      'SELECT get_student_profile($1)',
      [id]
    );
    res.json(result.rows[0].get_student_profile);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});
```

### Python / FastAPI

```python
from fastapi import FastAPI
import asyncpg
import json

app = FastAPI()

@app.get("/api/students/{student_id}/portfolio")
async def get_portfolio(student_id: str):
    conn = await asyncpg.connect(DATABASE_URL)
    try:
        result = await conn.fetchval(
            'SELECT get_student_profile($1)',
            student_id
        )
        return json.loads(result)
    finally:
        await conn.close()
```

## Расширение системы

### Возможные дополнения

1. **Система достижений и наград**
   - Хакатоны
   - Олимпиады
   - Конкурсы

2. **Публикации и статьи**
   - Научные публикации
   - Блог посты
   - Технические статьи

3. **Волонтерская деятельность**
   - Организации
   - Проекты
   - Роли

4. **Хобби и интересы**
   - Личные интересы
   - Внеучебная деятельность

5. **Система оценок и отзывов**
   - Отзывы от работодателей
   - Peer reviews
   - Рейтинговая система

## Безопасность

### Рекомендации

1. Используйте prepared statements для предотвращения SQL injection
2. Реализуйте Row Level Security (RLS) для multi-tenant приложений
3. Шифруйте чувствительные данные (адреса, телефоны)
4. Используйте SSL/TLS для подключений к БД
5. Регулярно создавайте резервные копии

### Пример настройки Row Level Security

```sql
ALTER TABLE students ENABLE ROW LEVEL SECURITY;

CREATE POLICY student_access ON students
  FOR ALL
  USING (student_id = current_user_id());
```

## Производительность

### Оптимизация запросов

1. Используйте представление `v_student_portfolio` для быстрых сводок
2. Применяйте EXPLAIN ANALYZE для анализа медленных запросов
3. Используйте индексы для часто запрашиваемых полей
4. Рассмотрите партиционирование для больших датасетов

### Пример оптимизированного запроса

```sql
-- Вместо множественных подзапросов
EXPLAIN ANALYZE
SELECT get_student_profile('550e8400-e29b-41d4-a716-446655440001'::uuid);
```

## Резервное копирование

### Создание backup

```bash
pg_dump -U postgres -d student_portfolio -F c -f student_portfolio_backup.dump
```

### Восстановление из backup

```bash
pg_restore -U postgres -d student_portfolio_new -F c student_portfolio_backup.dump
```

## Миграции

### Добавление нового поля

```sql
-- Добавить поле "website" в таблицу students
ALTER TABLE students
ADD COLUMN website TEXT;

-- Добавить индекс если нужно
CREATE INDEX idx_students_website ON students(website);
```

### Добавление новой таблицы

```sql
-- Таблица для хобби и интересов
CREATE TABLE hobbies (
    hobby_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    student_id UUID NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    hobby_name VARCHAR(200) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_hobbies_student_id ON hobbies(student_id);
```

## Поддержка и контрибьюция

Для вопросов и предложений по улучшению системы, пожалуйста:

1. Создайте issue с описанием проблемы/предложения
2. Предложите pull request с улучшениями
3. Обновите документацию при добавлении новых функций

## Лицензия

MIT License

## Автор

Student Portfolio System v1.0
Разработано для помощи студентам в создании профессиональных портфолио
