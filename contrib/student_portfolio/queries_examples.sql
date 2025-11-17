-- Student Portfolio System - Query Examples
-- Примеры запросов для работы с системой портфолио

-- ============================================
-- ОСНОВНЫЕ ЗАПРОСЫ (BASIC QUERIES)
-- ============================================

-- 1. Получить список всех студентов
SELECT student_id, first_name, last_name, email, phone
FROM students
ORDER BY last_name, first_name;

-- 2. Получить полное портфолио студента в JSON формате
SELECT get_student_profile('550e8400-e29b-41d4-a716-446655440001'::uuid);

-- 3. Получить сводку по всем студентам
SELECT * FROM v_student_portfolio
ORDER BY projects_count DESC, skills_count DESC;

-- ============================================
-- ПОИСК СТУДЕНТОВ (STUDENT SEARCH)
-- ============================================

-- 4. Найти студентов по навыку
SELECT DISTINCT
    s.first_name || ' ' || s.last_name as full_name,
    s.email,
    sk.skill_name,
    sk.proficiency_level,
    sk.years_of_experience
FROM students s
JOIN skills sk ON s.student_id = sk.student_id
WHERE sk.skill_name ILIKE '%React%'
   OR sk.skill_name ILIKE '%Python%'
ORDER BY sk.proficiency_level DESC, sk.years_of_experience DESC;

-- 5. Найти студентов с опытом работы в определенной компании
SELECT
    s.first_name || ' ' || s.last_name as full_name,
    s.email,
    w.company_name,
    w.position,
    w.start_date,
    w.end_date,
    CASE
        WHEN w.is_current THEN 'Текущее место работы'
        ELSE 'Прошлое место работы'
    END as status
FROM students s
JOIN work_experience w ON s.student_id = w.student_id
WHERE w.company_name ILIKE '%Яндекс%'
ORDER BY w.start_date DESC;

-- 6. Найти студентов с определенными сертификатами
SELECT
    s.first_name || ' ' || s.last_name as full_name,
    s.email,
    c.title as certification,
    c.issuing_organization,
    c.issue_date
FROM students s
JOIN certifications c ON s.student_id = c.student_id
WHERE c.title ILIKE '%AWS%'
   OR c.title ILIKE '%TensorFlow%'
   OR c.issuing_organization ILIKE '%Google%'
ORDER BY c.issue_date DESC;

-- 7. Найти студентов, владеющих несколькими языками
SELECT
    s.first_name || ' ' || s.last_name as full_name,
    s.email,
    COUNT(l.language_id) as language_count,
    array_agg(l.language_name || ' (' || l.proficiency_level || ')') as languages
FROM students s
JOIN languages l ON s.student_id = l.student_id
GROUP BY s.student_id, s.first_name, s.last_name, s.email
HAVING COUNT(l.language_id) >= 2
ORDER BY language_count DESC;

-- ============================================
-- СТАТИСТИКА (STATISTICS)
-- ============================================

-- 8. Топ студентов по количеству проектов
SELECT
    s.first_name || ' ' || s.last_name as full_name,
    s.email,
    COUNT(p.project_id) as project_count,
    array_agg(DISTINCT p.title) as projects
FROM students s
LEFT JOIN projects p ON s.student_id = p.student_id
GROUP BY s.student_id, s.first_name, s.last_name, s.email
ORDER BY project_count DESC
LIMIT 10;

-- 9. Самые популярные навыки
SELECT
    skill_name,
    skill_category,
    COUNT(*) as student_count,
    ROUND(AVG(years_of_experience), 1) as avg_experience
FROM skills
GROUP BY skill_name, skill_category
ORDER BY student_count DESC, avg_experience DESC
LIMIT 20;

-- 10. Самые популярные технологии в проектах
SELECT
    technology,
    COUNT(*) as usage_count
FROM (
    SELECT UNNEST(technologies) as technology
    FROM projects
) t
GROUP BY technology
ORDER BY usage_count DESC
LIMIT 20;

-- 11. Статистика по образованию
SELECT
    institution_name,
    COUNT(*) as student_count,
    ROUND(AVG(gpa), 2) as average_gpa
FROM education
GROUP BY institution_name
ORDER BY student_count DESC;

-- ============================================
-- ДЕТАЛЬНЫЕ ЗАПРОСЫ (DETAILED QUERIES)
-- ============================================

-- 12. Получить все проекты студента с деталями
SELECT
    p.title,
    p.description,
    p.project_type,
    p.role,
    p.technologies,
    p.github_url,
    p.demo_url,
    TO_CHAR(p.start_date, 'Month YYYY') as started,
    CASE
        WHEN p.is_ongoing THEN 'В процессе'
        ELSE TO_CHAR(p.end_date, 'Month YYYY')
    END as ended
FROM projects p
WHERE p.student_id = '550e8400-e29b-41d4-a716-446655440001'::uuid
ORDER BY p.start_date DESC;

-- 13. Получить полную историю работы студента
SELECT
    w.company_name,
    w.position,
    w.employment_type,
    TO_CHAR(w.start_date, 'Month YYYY') as started,
    CASE
        WHEN w.is_current THEN 'Настоящее время'
        ELSE TO_CHAR(w.end_date, 'Month YYYY')
    END as ended,
    CASE
        WHEN w.is_current THEN
            EXTRACT(YEAR FROM age(CURRENT_DATE, w.start_date)) || ' лет ' ||
            EXTRACT(MONTH FROM age(CURRENT_DATE, w.start_date)) || ' мес.'
        ELSE
            EXTRACT(YEAR FROM age(w.end_date, w.start_date)) || ' лет ' ||
            EXTRACT(MONTH FROM age(w.end_date, w.start_date)) || ' мес.'
    END as duration,
    w.responsibilities,
    w.achievements,
    w.technologies_used
FROM work_experience w
WHERE w.student_id = '550e8400-e29b-41d4-a716-446655440001'::uuid
ORDER BY w.start_date DESC;

-- 14. Получить навыки студента, сгруппированные по категориям
SELECT
    skill_category,
    json_agg(
        json_build_object(
            'name', skill_name,
            'level', proficiency_level,
            'experience', years_of_experience
        ) ORDER BY proficiency_level DESC, years_of_experience DESC
    ) as skills
FROM skills
WHERE student_id = '550e8400-e29b-41d4-a716-446655440001'::uuid
GROUP BY skill_category
ORDER BY skill_category;

-- 15. Получить все сертификаты студента
SELECT
    c.title,
    c.issuing_organization,
    TO_CHAR(c.issue_date, 'DD.MM.YYYY') as issued,
    CASE
        WHEN c.expiration_date IS NULL THEN 'Бессрочный'
        WHEN c.expiration_date < CURRENT_DATE THEN 'Истек ' || TO_CHAR(c.expiration_date, 'DD.MM.YYYY')
        ELSE 'Действителен до ' || TO_CHAR(c.expiration_date, 'DD.MM.YYYY')
    END as status,
    c.credential_url,
    c.skills_gained
FROM certifications c
WHERE c.student_id = '550e8400-e29b-41d4-a716-446655440001'::uuid
ORDER BY c.issue_date DESC;

-- ============================================
-- АНАЛИТИКА (ANALYTICS)
-- ============================================

-- 16. Студенты с наибольшим опытом (по годам работы)
SELECT
    s.first_name || ' ' || s.last_name as full_name,
    s.email,
    COUNT(w.experience_id) as jobs_count,
    SUM(
        CASE
            WHEN w.is_current THEN EXTRACT(YEAR FROM age(CURRENT_DATE, w.start_date))
            ELSE EXTRACT(YEAR FROM age(w.end_date, w.start_date))
        END
    ) as total_years_experience
FROM students s
LEFT JOIN work_experience w ON s.student_id = w.student_id
GROUP BY s.student_id, s.first_name, s.last_name, s.email
ORDER BY total_years_experience DESC NULLS LAST;

-- 17. Студенты с активными проектами
SELECT
    s.first_name || ' ' || s.last_name as full_name,
    s.email,
    COUNT(p.project_id) as ongoing_projects,
    array_agg(p.title) as project_titles
FROM students s
JOIN projects p ON s.student_id = p.student_id
WHERE p.is_ongoing = true
GROUP BY s.student_id, s.first_name, s.last_name, s.email
ORDER BY ongoing_projects DESC;

-- 18. Средний GPA по студентам
SELECT
    s.first_name || ' ' || s.last_name as full_name,
    ROUND(AVG(e.gpa), 2) as average_gpa,
    COUNT(e.education_id) as education_records
FROM students s
JOIN education e ON s.student_id = e.student_id
WHERE e.gpa IS NOT NULL
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY average_gpa DESC;

-- 19. Студенты, обучающиеся в настоящее время
SELECT
    s.first_name || ' ' || s.last_name as full_name,
    s.email,
    e.institution_name,
    e.degree,
    e.field_of_study,
    TO_CHAR(e.start_date, 'Month YYYY') as started
FROM students s
JOIN education e ON s.student_id = e.student_id
WHERE e.is_current = true
ORDER BY e.start_date DESC;

-- 20. Студенты с наибольшим количеством технологий
SELECT
    s.first_name || ' ' || s.last_name as full_name,
    s.email,
    COUNT(DISTINCT technology) as tech_count,
    array_agg(DISTINCT technology ORDER BY technology) as technologies
FROM students s
JOIN projects p ON s.student_id = p.student_id,
LATERAL UNNEST(p.technologies) as technology
GROUP BY s.student_id, s.first_name, s.last_name, s.email
ORDER BY tech_count DESC
LIMIT 10;

-- ============================================
-- ПОИСК ПО КРИТЕРИЯМ (ADVANCED SEARCH)
-- ============================================

-- 21. Найти студентов по нескольким критериям
-- (например: знает Python, имеет опыт работы, есть проекты на GitHub)
SELECT DISTINCT
    s.first_name || ' ' || s.last_name as full_name,
    s.email,
    s.github_url,
    (SELECT COUNT(*) FROM projects WHERE student_id = s.student_id) as projects_count,
    (SELECT COUNT(*) FROM work_experience WHERE student_id = s.student_id) as jobs_count
FROM students s
WHERE s.student_id IN (
    SELECT student_id FROM skills WHERE skill_name ILIKE '%Python%'
)
AND s.student_id IN (
    SELECT student_id FROM work_experience
)
AND s.student_id IN (
    SELECT student_id FROM projects WHERE github_url IS NOT NULL
)
ORDER BY projects_count DESC, jobs_count DESC;

-- 22. Студенты с экспертными навыками
SELECT
    s.first_name || ' ' || s.last_name as full_name,
    s.email,
    array_agg(sk.skill_name) as expert_skills
FROM students s
JOIN skills sk ON s.student_id = sk.student_id
WHERE sk.proficiency_level = 'Expert'
GROUP BY s.student_id, s.first_name, s.last_name, s.email
HAVING COUNT(sk.skill_id) >= 2
ORDER BY array_length(array_agg(sk.skill_name), 1) DESC;

-- ============================================
-- ОТЧЕТЫ (REPORTS)
-- ============================================

-- 23. Сводный отчет по студенту (Resume Format)
SELECT
    s.first_name || ' ' || s.middle_name || ' ' || s.last_name as full_name,
    s.email,
    s.phone,
    s.city || ', ' || s.country as location,
    s.summary,
    s.career_objective,
    s.linkedin_url,
    s.github_url,
    s.portfolio_url,
    (SELECT json_agg(
        json_build_object(
            'institution', institution_name,
            'degree', degree,
            'field', field_of_study,
            'gpa', gpa,
            'period', TO_CHAR(start_date, 'YYYY') || ' - ' ||
                     CASE WHEN is_current THEN 'Present' ELSE TO_CHAR(end_date, 'YYYY') END
        ) ORDER BY start_date DESC
    ) FROM education WHERE student_id = s.student_id) as education,
    (SELECT json_agg(
        json_build_object(
            'company', company_name,
            'position', position,
            'period', TO_CHAR(start_date, 'Mon YYYY') || ' - ' ||
                     CASE WHEN is_current THEN 'Present' ELSE TO_CHAR(end_date, 'Mon YYYY') END,
            'responsibilities', responsibilities,
            'achievements', achievements
        ) ORDER BY start_date DESC
    ) FROM work_experience WHERE student_id = s.student_id) as experience,
    (SELECT json_agg(
        json_build_object(
            'title', title,
            'description', description,
            'technologies', technologies,
            'url', github_url
        ) ORDER BY start_date DESC
    ) FROM projects WHERE student_id = s.student_id) as projects,
    (SELECT json_agg(
        json_build_object(
            'category', skill_category,
            'skills', array_agg(skill_name || ' (' || proficiency_level || ')')
        )
    ) FROM (
        SELECT skill_category, skill_name, proficiency_level
        FROM skills
        WHERE student_id = s.student_id
        ORDER BY skill_category, proficiency_level DESC
    ) grouped_skills GROUP BY skill_category) as skills
FROM students s
WHERE s.student_id = '550e8400-e29b-41d4-a716-446655440001'::uuid;

-- 24. Экспорт данных для резюме в простом формате
SELECT
    'ЛИЧНАЯ ИНФОРМАЦИЯ' as section,
    s.first_name || ' ' || s.last_name as info
FROM students s
WHERE s.student_id = '550e8400-e29b-41d4-a716-446655440001'::uuid
UNION ALL
SELECT 'Email', s.email FROM students s WHERE s.student_id = '550e8400-e29b-41d4-a716-446655440001'::uuid
UNION ALL
SELECT 'Телефон', s.phone FROM students s WHERE s.student_id = '550e8400-e29b-41d4-a716-446655440001'::uuid
UNION ALL
SELECT '', ''
UNION ALL
SELECT 'ОБРАЗОВАНИЕ', ''
UNION ALL
SELECT
    e.degree || ', ' || e.field_of_study,
    e.institution_name || ' (' || TO_CHAR(e.start_date, 'YYYY') || '-' ||
    CASE WHEN e.is_current THEN 'н.в.' ELSE TO_CHAR(e.end_date, 'YYYY') END || ')'
FROM education e
WHERE e.student_id = '550e8400-e29b-41d4-a716-446655440001'::uuid
ORDER BY 1;

-- ============================================
-- MAINTENANCE QUERIES
-- ============================================

-- 25. Проверка целостности данных
SELECT
    'Students without skills' as issue,
    COUNT(*) as count
FROM students s
LEFT JOIN skills sk ON s.student_id = sk.student_id
WHERE sk.skill_id IS NULL
UNION ALL
SELECT
    'Students without projects',
    COUNT(*)
FROM students s
LEFT JOIN projects p ON s.student_id = p.student_id
WHERE p.project_id IS NULL
UNION ALL
SELECT
    'Students without work experience',
    COUNT(*)
FROM students s
LEFT JOIN work_experience w ON s.student_id = w.student_id
WHERE w.experience_id IS NULL;

-- 26. Найти дубликаты по email
SELECT
    email,
    COUNT(*) as count
FROM students
GROUP BY email
HAVING COUNT(*) > 1;

-- 27. Обновить все updated_at для студента
UPDATE students
SET updated_at = CURRENT_TIMESTAMP
WHERE student_id = '550e8400-e29b-41d4-a716-446655440001'::uuid;

-- Эти запросы помогут вам эффективно работать с системой портфолио студента!
