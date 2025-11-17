-- Sample Data for Student Portfolio System
-- Примеры данных для системы портфолио студента

-- Insert sample students
INSERT INTO students (
    student_id,
    first_name,
    last_name,
    middle_name,
    email,
    phone,
    date_of_birth,
    address,
    city,
    country,
    postal_code,
    linkedin_url,
    github_url,
    portfolio_url,
    summary,
    career_objective
) VALUES
(
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'Иван',
    'Петров',
    'Сергеевич',
    'ivan.petrov@email.com',
    '+7-999-123-4567',
    '2001-05-15',
    'ул. Ленина, д. 10, кв. 25',
    'Москва',
    'Россия',
    '123456',
    'https://linkedin.com/in/ivanpetrov',
    'https://github.com/ivanpetrov',
    'https://ivanpetrov.dev',
    'Амбициозный студент факультета компьютерных наук с отличными навыками в full-stack разработке. Опыт работы с современными технологиями и участие в open-source проектах. Страстный разработчик, стремящийся к созданию инновационных решений.',
    'Получить позицию Junior Full-Stack Developer в инновационной IT-компании, где смогу применить свои знания в веб-разработке и продолжить профессиональный рост.'
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'Анна',
    'Смирнова',
    'Дмитриевна',
    'anna.smirnova@email.com',
    '+7-999-765-4321',
    '2002-08-22',
    'пр. Мира, д. 45, кв. 12',
    'Санкт-Петербург',
    'Россия',
    '654321',
    'https://linkedin.com/in/annasmirnova',
    'https://github.com/annasmirnova',
    'https://annasmirnova.dev',
    'Талантливый студент с фокусом на data science и машинном обучении. Опыт анализа данных и создания ML-моделей. Увлечена применением искусственного интеллекта для решения реальных проблем.',
    'Начать карьеру как Data Scientist или ML Engineer в компании, работающей с большими данными и современными технологиями машинного обучения.'
);

-- Insert education records
INSERT INTO education (
    student_id,
    institution_name,
    degree,
    field_of_study,
    start_date,
    end_date,
    is_current,
    gpa,
    max_gpa,
    location,
    description,
    achievements
) VALUES
(
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'Московский Государственный Университет',
    'Бакалавр',
    'Компьютерные науки',
    '2019-09-01',
    '2023-06-30',
    false,
    4.8,
    5.0,
    'Москва, Россия',
    'Специализация в области веб-разработки и программной инженерии',
    ARRAY['Красный диплом', 'Победитель хакатона МГУ 2022', 'Стипендиат президентской программы']
),
(
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'Московский Государственный Университет',
    'Магистр',
    'Программная инженерия',
    '2023-09-01',
    NULL,
    true,
    4.9,
    5.0,
    'Москва, Россия',
    'Углубленное изучение архитектуры программного обеспечения и cloud computing',
    ARRAY['Публикация научной статьи в РИНЦ']
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'Санкт-Петербургский Государственный Университет',
    'Бакалавр',
    'Прикладная математика и информатика',
    '2020-09-01',
    '2024-06-30',
    false,
    4.7,
    5.0,
    'Санкт-Петербург, Россия',
    'Фокус на машинном обучении и анализе данных',
    ARRAY['Диплом с отличием', '1 место на конкурсе студенческих проектов по Data Science']
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'Санкт-Петербургский Государственный Университет',
    'Магистр',
    'Data Science',
    '2024-09-01',
    NULL,
    true,
    5.0,
    5.0,
    'Санкт-Петербург, Россия',
    'Специализация в deep learning и computer vision',
    ARRAY[]
);

-- Insert work experience
INSERT INTO work_experience (
    student_id,
    company_name,
    position,
    employment_type,
    location,
    start_date,
    end_date,
    is_current,
    description,
    responsibilities,
    achievements,
    technologies_used
) VALUES
(
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'Яндекс',
    'Стажер Frontend Developer',
    'Internship',
    'Москва, Россия',
    '2022-06-01',
    '2022-09-30',
    false,
    'Разработка пользовательских интерфейсов для веб-приложений Яндекса',
    ARRAY[
        'Разработка React-компонентов для внутренних сервисов',
        'Оптимизация производительности фронтенда',
        'Участие в code review',
        'Написание unit и integration тестов'
    ],
    ARRAY[
        'Улучшена производительность загрузки страницы на 30%',
        'Разработаны 15+ переиспользуемых компонентов',
        'Получен оффер на постоянную работу'
    ],
    ARRAY['React', 'TypeScript', 'Redux', 'Jest', 'Webpack', 'CSS Modules']
),
(
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'StartupHub',
    'Junior Full-Stack Developer',
    'Part-time',
    'Москва, Россия (удаленно)',
    '2023-02-01',
    NULL,
    true,
    'Разработка веб-приложений для стартапов в области fintech',
    ARRAY[
        'Full-stack разработка на Node.js и React',
        'Проектирование и реализация REST API',
        'Работа с базами данных PostgreSQL и MongoDB',
        'Интеграция с платежными системами',
        'Менторство junior разработчиков'
    ],
    ARRAY[
        'Разработал с нуля MVP для 3 стартапов',
        'Внедрил CI/CD pipeline, сократив время деплоя на 60%',
        'Оптимизировал database queries, улучшив производительность на 40%'
    ],
    ARRAY['Node.js', 'React', 'PostgreSQL', 'MongoDB', 'Docker', 'AWS', 'Express.js', 'TypeScript']
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'DataLab',
    'Data Science Intern',
    'Internship',
    'Санкт-Петербург, Россия',
    '2023-06-01',
    '2023-09-30',
    false,
    'Анализ данных и разработка ML-моделей для бизнес-задач',
    ARRAY[
        'Очистка и предобработка больших объемов данных',
        'Разработка предсказательных моделей',
        'Визуализация данных для отчетов',
        'A/B тестирование'
    ],
    ARRAY[
        'Разработана модель прогнозирования оттока клиентов с точностью 87%',
        'Автоматизирован процесс создания еженедельных отчетов',
        'Создана интерактивная dashboard для визуализации KPI'
    ],
    ARRAY['Python', 'Pandas', 'Scikit-learn', 'TensorFlow', 'Jupyter', 'SQL', 'Tableau']
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'AI Research Lab',
    'Research Assistant',
    'Part-time',
    'Санкт-Петербург, Россия',
    '2024-02-01',
    NULL,
    true,
    'Исследования в области computer vision и deep learning',
    ARRAY[
        'Разработка и обучение нейронных сетей',
        'Исследование новых архитектур для image recognition',
        'Написание научных статей',
        'Участие в конференциях'
    ],
    ARRAY[
        'Разработана новая архитектура CNN с улучшенной точностью на 5%',
        'Опубликована статья на международной конференции',
        'Получен грант на дальнейшие исследования'
    ],
    ARRAY['PyTorch', 'TensorFlow', 'OpenCV', 'Python', 'CUDA', 'Linux']
);

-- Insert projects
INSERT INTO projects (
    student_id,
    title,
    description,
    project_type,
    start_date,
    end_date,
    is_ongoing,
    github_url,
    demo_url,
    technologies,
    role,
    team_size,
    key_features,
    challenges_solved
) VALUES
(
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'E-Commerce Platform',
    'Полнофункциональная платформа электронной коммерции с поддержкой множественных продавцов, системой платежей и управлением заказами. Включает административную панель, пользовательский интерфейс для покупателей и seller dashboard.',
    'Web Application',
    '2023-01-15',
    '2023-06-30',
    false,
    'https://github.com/ivanpetrov/ecommerce-platform',
    'https://demo.ecommerce-platform.dev',
    ARRAY['React', 'Node.js', 'PostgreSQL', 'Redis', 'Docker', 'AWS', 'Stripe API', 'Socket.io'],
    'Full-Stack Developer & Team Lead',
    4,
    ARRAY[
        'Многопользовательская архитектура',
        'Real-time уведомления',
        'Интеграция с платежными системами',
        'Продвинутая система поиска и фильтрации',
        'Responsive дизайн',
        'Admin dashboard с аналитикой'
    ],
    ARRAY[
        'Масштабируемая архитектура для обработки 10000+ одновременных пользователей',
        'Оптимизация запросов к БД для быстрого поиска среди миллионов товаров',
        'Безопасная обработка платежей и персональных данных',
        'Реализация real-time обновлений без перезагрузки страницы'
    ]
),
(
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'Task Management System',
    'Система управления задачами в стиле Trello/Jira для командной работы. Включает drag-and-drop интерфейс, систему уведомлений, временные метки и интеграцию с календарем.',
    'Web Application',
    '2022-09-01',
    '2022-12-20',
    false,
    'https://github.com/ivanpetrov/task-manager',
    'https://task-manager-demo.dev',
    ARRAY['Vue.js', 'Express.js', 'MongoDB', 'Socket.io', 'JWT', 'Docker'],
    'Solo Developer',
    1,
    ARRAY[
        'Drag-and-drop интерфейс',
        'Real-time collaboration',
        'Канбан и список режимы',
        'Временные треки и отчеты',
        'Интеграция с Google Calendar',
        'Mobile responsive'
    ],
    ARRAY[
        'Реализация плавного drag-and-drop с оптимистичными обновлениями',
        'Синхронизация изменений в реальном времени между пользователями',
        'Оффлайн режим с последующей синхронизацией'
    ]
),
(
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'Open Source Library: React-Smooth-Forms',
    'Open-source библиотека для создания форм в React приложениях с встроенной валидацией, обработкой ошибок и красивыми анимациями.',
    'Open Source',
    '2023-07-01',
    NULL,
    true,
    'https://github.com/ivanpetrov/react-smooth-forms',
    'https://react-smooth-forms.dev',
    ARRAY['React', 'TypeScript', 'Jest', 'Storybook', 'Rollup'],
    'Maintainer & Creator',
    1,
    ARRAY[
        'Declarative API',
        'Built-in валидация',
        'TypeScript support',
        'Полная документация',
        '500+ stars на GitHub',
        'NPM пакет с 5000+ загрузок/месяц'
    ],
    ARRAY[
        'Создание гибкого API для различных use-cases',
        'Обеспечение type-safety с TypeScript',
        'Написание comprehensive документации',
        'Поддержка сообщества и обработка issues'
    ]
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'Customer Churn Prediction System',
    'Machine Learning система для прогнозирования оттока клиентов в телеком индустрии. Включает data pipeline, модель предсказания и web dashboard для визуализации результатов.',
    'Data Science',
    '2023-03-01',
    '2023-08-30',
    false,
    'https://github.com/annasmirnova/churn-prediction',
    'https://churn-dashboard.dev',
    ARRAY['Python', 'Scikit-learn', 'Pandas', 'Flask', 'PostgreSQL', 'Docker', 'Plotly'],
    'Data Scientist',
    3,
    ARRAY[
        'Automated data pipeline',
        'Ensemble модель (Random Forest + XGBoost)',
        'Feature importance analysis',
        'Interactive dashboard',
        'API для интеграции',
        'Точность предсказания 87%'
    ],
    ARRAY[
        'Обработка несбалансированных данных (1:10 ratio)',
        'Feature engineering для улучшения точности',
        'Оптимизация гиперпараметров',
        'Deployment модели в production'
    ]
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'Image Classification with Deep Learning',
    'Проект по классификации изображений медицинских снимков для раннего обнаружения заболеваний. Использует transfer learning и custom CNN архитектуру.',
    'Deep Learning',
    '2024-01-15',
    '2024-05-30',
    false,
    'https://github.com/annasmirnova/medical-image-classification',
    NULL,
    ARRAY['PyTorch', 'TensorFlow', 'OpenCV', 'Python', 'CUDA', 'Jupyter'],
    'ML Engineer',
    2,
    ARRAY[
        'Transfer learning с ResNet50',
        'Custom CNN архитектура',
        'Data augmentation',
        'Точность 94% на test set',
        'Grad-CAM для интерпретации',
        'Web API для inference'
    ],
    ARRAY[
        'Работа с ограниченным dataset (2000 изображений)',
        'Избежание overfitting через augmentation',
        'Оптимизация модели для быстрого inference',
        'Обеспечение интерпретируемости предсказаний'
    ]
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'NLP Sentiment Analysis Tool',
    'Инструмент для анализа тональности текстов в социальных сетях и отзывах. Поддерживает русский и английский языки.',
    'NLP',
    '2024-06-01',
    NULL,
    true,
    'https://github.com/annasmirnova/sentiment-analyzer',
    'https://sentiment-analyzer.dev',
    ARRAY['Python', 'Transformers', 'BERT', 'FastAPI', 'Docker', 'React'],
    'Solo Developer',
    1,
    ARRAY[
        'Multilingual support (RU/EN)',
        'BERT-based model',
        'Real-time analysis',
        'Batch processing',
        'REST API',
        'Web interface'
    ],
    ARRAY[
        'Fine-tuning BERT для русского языка',
        'Оптимизация для real-time inference',
        'Обработка сленга и неформального языка',
        'Deployment с минимальной latency'
    ]
);

-- Insert skills
INSERT INTO skills (student_id, skill_name, skill_category, proficiency_level, years_of_experience, description) VALUES
-- Student 1 skills
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'JavaScript', 'Programming Languages', 'Expert', 4.0, 'Extensive experience with modern ES6+ features'),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'TypeScript', 'Programming Languages', 'Advanced', 3.0, 'Strong typing and advanced TypeScript patterns'),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'Python', 'Programming Languages', 'Intermediate', 2.0, 'Backend development and scripting'),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'React', 'Frontend Frameworks', 'Expert', 3.5, 'Hooks, Context API, custom hooks, optimization'),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'Vue.js', 'Frontend Frameworks', 'Advanced', 2.0, 'Composition API, Vuex, Vue Router'),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'Node.js', 'Backend Technologies', 'Advanced', 3.0, 'Express, RESTful APIs, microservices'),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'PostgreSQL', 'Databases', 'Advanced', 2.5, 'Query optimization, indexing, transactions'),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'MongoDB', 'Databases', 'Intermediate', 2.0, 'Schema design, aggregation pipeline'),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'Redis', 'Databases', 'Intermediate', 1.5, 'Caching, pub/sub, sessions'),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'Docker', 'DevOps', 'Advanced', 2.0, 'Containerization, Docker Compose, optimization'),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'AWS', 'Cloud Platforms', 'Intermediate', 1.5, 'EC2, S3, RDS, Lambda'),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'Git', 'Tools', 'Expert', 4.0, 'Git flow, rebasing, conflict resolution'),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'Jest', 'Testing', 'Advanced', 2.5, 'Unit testing, integration testing, mocking'),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'CI/CD', 'DevOps', 'Intermediate', 1.5, 'GitHub Actions, Jenkins, automation'),
-- Student 2 skills
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'Python', 'Programming Languages', 'Expert', 4.0, 'Data science, ML, deep learning'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'R', 'Programming Languages', 'Intermediate', 2.0, 'Statistical analysis, data visualization'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'SQL', 'Programming Languages', 'Advanced', 3.0, 'Complex queries, optimization, analytics'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'Pandas', 'Data Science Libraries', 'Expert', 3.5, 'Data manipulation, analysis, cleaning'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'NumPy', 'Data Science Libraries', 'Expert', 3.5, 'Numerical computing, array operations'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'Scikit-learn', 'Machine Learning', 'Expert', 3.0, 'Classical ML algorithms, pipelines'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'TensorFlow', 'Deep Learning', 'Advanced', 2.5, 'Neural networks, model training'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'PyTorch', 'Deep Learning', 'Advanced', 2.5, 'Deep learning, computer vision'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'Keras', 'Deep Learning', 'Advanced', 2.0, 'Rapid prototyping, transfer learning'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'Matplotlib', 'Data Visualization', 'Advanced', 3.0, 'Statistical plots, customization'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'Seaborn', 'Data Visualization', 'Advanced', 2.5, 'Statistical visualizations'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'Tableau', 'Data Visualization', 'Intermediate', 1.5, 'Business intelligence, dashboards'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'Jupyter', 'Tools', 'Expert', 3.5, 'Interactive computing, notebooks'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'Git', 'Tools', 'Advanced', 3.0, 'Version control, collaboration');

-- Insert certifications
INSERT INTO certifications (
    student_id,
    title,
    issuing_organization,
    issue_date,
    expiration_date,
    credential_id,
    credential_url,
    description,
    skills_gained
) VALUES
(
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'AWS Certified Solutions Architect - Associate',
    'Amazon Web Services',
    '2023-05-15',
    '2026-05-15',
    'AWS-ASA-12345',
    'https://aws.amazon.com/certification/verify/12345',
    'Certification demonstrating ability to design distributed systems on AWS',
    ARRAY['AWS Architecture', 'Cloud Security', 'Cost Optimization', 'High Availability']
),
(
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'Meta Front-End Developer Professional Certificate',
    'Meta (Facebook)',
    '2022-11-20',
    NULL,
    'COURSERA-FE-67890',
    'https://coursera.org/verify/67890',
    'Comprehensive front-end development program covering React and modern web technologies',
    ARRAY['React', 'JavaScript', 'HTML5', 'CSS3', 'Git', 'Testing']
),
(
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'Docker Certified Associate',
    'Docker Inc.',
    '2023-08-10',
    '2025-08-10',
    'DOCKER-CA-11223',
    'https://docker.com/certification/verify/11223',
    'Professional certification for Docker containerization',
    ARRAY['Docker', 'Containerization', 'Orchestration', 'DevOps']
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'TensorFlow Developer Certificate',
    'TensorFlow',
    '2023-09-15',
    NULL,
    'TF-DEV-44556',
    'https://tensorflow.org/certificate/44556',
    'Demonstrates proficiency in using TensorFlow for deep learning applications',
    ARRAY['TensorFlow', 'Deep Learning', 'Neural Networks', 'Model Deployment']
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'IBM Data Science Professional Certificate',
    'IBM',
    '2023-03-20',
    NULL,
    'IBM-DS-77889',
    'https://coursera.org/verify/77889',
    'Comprehensive data science program covering analysis, visualization, and machine learning',
    ARRAY['Python', 'SQL', 'Data Analysis', 'Machine Learning', 'Data Visualization']
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'Deep Learning Specialization',
    'DeepLearning.AI',
    '2023-12-05',
    NULL,
    'DL-SPEC-99001',
    'https://coursera.org/verify/99001',
    'Advanced deep learning specialization covering CNNs, RNNs, and transformers',
    ARRAY['Deep Learning', 'CNNs', 'RNNs', 'Transformers', 'PyTorch', 'TensorFlow']
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'Tableau Desktop Specialist',
    'Tableau',
    '2024-02-28',
    '2026-02-28',
    'TABLEAU-DS-22334',
    'https://tableau.com/verify/22334',
    'Certification in data visualization and business intelligence',
    ARRAY['Tableau', 'Data Visualization', 'Business Intelligence', 'Dashboards']
);

-- Insert languages
INSERT INTO languages (student_id, language_name, proficiency_level, is_native) VALUES
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'Русский', 'Native', true),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'Английский', 'Professional Working', false),
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'Немецкий', 'Limited Working', false),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'Русский', 'Native', true),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'Английский', 'Full Professional', false),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'Французский', 'Elementary', false);

-- Insert references
INSERT INTO references (
    student_id,
    name,
    position,
    company,
    email,
    phone,
    relationship
) VALUES
(
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'Петр Иванович Сидоров',
    'Senior Software Engineer',
    'Яндекс',
    'p.sidorov@yandex.ru',
    '+7-999-111-2233',
    'Supervisor during internship'
),
(
    '550e8400-e29b-41d4-a716-446655440001'::uuid,
    'Мария Александровна Козлова',
    'CTO',
    'StartupHub',
    'm.kozlova@startuphub.ru',
    '+7-999-444-5566',
    'Current supervisor'
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'Дмитрий Сергеевич Волков',
    'Lead Data Scientist',
    'DataLab',
    'd.volkov@datalab.ru',
    '+7-999-777-8899',
    'Internship mentor'
),
(
    '550e8400-e29b-41d4-a716-446655440002'::uuid,
    'Елена Викторовна Морозова',
    'Research Director',
    'AI Research Lab',
    'e.morozova@ailab.ru',
    '+7-999-000-1122',
    'Current research supervisor'
);

-- Query examples
-- Примеры запросов для работы с портфолио

-- Get complete portfolio for a student
-- Получить полное портфолио студента
SELECT get_student_profile('550e8400-e29b-41d4-a716-446655440001'::uuid);

-- Get all students with their portfolio summary
-- Получить всех студентов с кратким описанием портфолио
SELECT * FROM v_student_portfolio ORDER BY created_at DESC;

-- Find students by skill
-- Найти студентов по навыку
SELECT DISTINCT s.first_name, s.last_name, s.email, sk.skill_name, sk.proficiency_level
FROM students s
JOIN skills sk ON s.student_id = sk.student_id
WHERE sk.skill_name ILIKE '%python%'
ORDER BY sk.proficiency_level DESC;

-- Get students with most projects
-- Получить студентов с наибольшим количеством проектов
SELECT s.first_name, s.last_name, COUNT(p.project_id) as project_count
FROM students s
LEFT JOIN projects p ON s.student_id = p.student_id
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY project_count DESC;

-- Get students with specific certifications
-- Получить студентов с определенными сертификатами
SELECT s.first_name, s.last_name, c.title, c.issuing_organization
FROM students s
JOIN certifications c ON s.student_id = c.student_id
WHERE c.title ILIKE '%aws%' OR c.title ILIKE '%tensorflow%'
ORDER BY c.issue_date DESC;
