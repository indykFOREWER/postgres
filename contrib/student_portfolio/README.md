# Портфолио студента градостроительства

Современный, адаптивный веб-сайт портфолио для студента градостроительства, созданный с использованием чистого HTML, CSS и JavaScript.

![Portfolio Preview](preview.png)

## 🌟 Особенности

### Дизайн
- ✨ Современный и чистый дизайн
- 📱 Полностью адаптивный (мобильные устройства, планшеты, десктопы)
- 🎨 Градиентные цвета и плавные анимации
- 🖼️ Интерактивное портфолио с фильтрацией
- 🌙 Оптимизирован для различных размеров экранов

### Функциональность
- 🎯 Одностраничный сайт с плавной прокруткой
- 📂 Фильтрация проектов по категориям
- 🔍 Модальные окна с подробной информацией о проектах
- 📊 Анимированные индикаторы навыков
- 📧 Контактная форма
- 🍔 Адаптивное мобильное меню

## 📁 Структура проекта

```
student_portfolio/
├── index.html          # Главная страница
├── css/
│   └── style.css      # Все стили
├── js/
│   └── script.js      # JavaScript функциональность
├── images/            # Папка для изображений проектов
├── projects/          # Дополнительные файлы проектов
└── README.md          # Документация
```

## 🚀 Быстрый старт

### Вариант 1: Локальный запуск

1. Клонируйте репозиторий или скачайте файлы:
```bash
git clone [repository-url]
cd student_portfolio
```

2. Откройте `index.html` в браузере:
   - Двойной клик по файлу
   - Или через браузер: File → Open File → index.html

### Вариант 2: Локальный сервер

Для корректной работы рекомендуется использовать локальный сервер:

**С помощью Python:**
```bash
# Python 3
python -m http.server 8000

# Python 2
python -m SimpleHTTPServer 8000
```

**С помощью Node.js (http-server):**
```bash
npm install -g http-server
http-server
```

**С помощью PHP:**
```bash
php -S localhost:8000
```

Затем откройте браузер и перейдите по адресу: `http://localhost:8000`

### Вариант 3: VS Code Live Server

1. Установите расширение "Live Server" в VS Code
2. Откройте проект в VS Code
3. Правый клик на `index.html` → "Open with Live Server"

## 🎨 Персонализация

### 1. Изменение личной информации

Откройте `index.html` и отредактируйте:

```html
<!-- Hero Section -->
<h1 class="hero-title">Ваше Имя</h1>
<p class="hero-subtitle">Ваша специальность</p>
<p class="hero-description">Ваше описание</p>

<!-- About Section -->
<!-- Измените текст в секции "О себе" -->

<!-- Contact Section -->
<!-- Обновите контактную информацию -->
```

### 2. Изменение цветовой схемы

Откройте `css/style.css` и измените CSS переменные:

```css
:root {
    --primary-color: #2c3e50;      /* Основной цвет */
    --secondary-color: #3498db;    /* Вторичный цвет */
    --accent-color: #e74c3c;       /* Акцентный цвет */
    --text-dark: #2c3e50;          /* Цвет текста */
    --text-light: #7f8c8d;         /* Светлый текст */
}
```

### 3. Добавление своих проектов

#### В HTML (index.html):

```html
<div class="portfolio-item" data-category="urban">
    <div class="portfolio-image">
        <img src="images/your-project.jpg" alt="Название проекта">
        <div class="portfolio-overlay">
            <h3>Название проекта</h3>
            <p>Описание</p>
            <a href="#" class="view-project" data-project="7">
                <i class="fas fa-eye"></i> Подробнее
            </a>
        </div>
    </div>
    <div class="portfolio-info">
        <h4>Название проекта</h4>
        <p class="project-type">Категория | Год</p>
    </div>
</div>
```

#### В JavaScript (js/script.js):

```javascript
const projects = {
    7: {
        title: 'Ваш новый проект',
        category: 'Категория',
        year: '2024',
        description: 'Описание проекта...',
        challenge: 'Задача проекта...',
        solution: 'Решение...',
        features: [
            'Особенность 1',
            'Особенность 2'
        ],
        tools: 'Список инструментов'
    }
};
```

### 4. Добавление изображений

1. Поместите изображения в папку `images/`
2. Обновите пути в HTML:

```html
<img src="images/your-image.jpg" alt="Description">
```

Рекомендуемые размеры:
- Изображения проектов: 800x600px
- Фото профиля: 400x400px
- Оптимизируйте изображения перед загрузкой (используйте tinypng.com)

### 5. Обновление навыков

В `index.html` найдите секцию Skills и измените:

```html
<div class="skill-item">
    <div class="skill-header">
        <span>Название навыка</span>
        <span>90%</span>
    </div>
    <div class="skill-bar">
        <div class="skill-progress" style="width: 90%"></div>
    </div>
</div>
```

### 6. Изменение социальных ссылок

```html
<div class="social-links">
    <a href="https://linkedin.com/in/your-profile" class="social-link">
        <i class="fab fa-linkedin"></i>
    </a>
    <a href="https://behance.net/your-profile" class="social-link">
        <i class="fab fa-behance"></i>
    </a>
    <!-- Добавьте свои ссылки -->
</div>
```

## 📧 Настройка контактной формы

Текущая форма использует простой JavaScript alert. Для реальной отправки email:

### Вариант 1: EmailJS (бесплатно)

1. Зарегистрируйтесь на [EmailJS](https://www.emailjs.com/)
2. Добавьте в `index.html` перед закрывающим `</body>`:

```html
<script src="https://cdn.emailjs.com/dist/email.min.js"></script>
<script>
    emailjs.init("YOUR_USER_ID");
</script>
```

3. Обновите обработчик формы в `js/script.js`:

```javascript
contactForm.addEventListener('submit', (e) => {
    e.preventDefault();

    emailjs.send("YOUR_SERVICE_ID", "YOUR_TEMPLATE_ID", {
        from_name: document.getElementById('name').value,
        from_email: document.getElementById('email').value,
        subject: document.getElementById('subject').value,
        message: document.getElementById('message').value
    }).then(() => {
        alert('Сообщение отправлено!');
        contactForm.reset();
    });
});
```

### Вариант 2: Formspree (бесплатно)

Измените форму в `index.html`:

```html
<form action="https://formspree.io/f/YOUR_FORM_ID" method="POST" class="contact-form">
    <!-- форма остается без изменений -->
</form>
```

### Вариант 3: Backend API

Создайте собственный backend на Node.js, PHP или другом языке.

## 🌐 Деплой (Публикация)

### GitHub Pages (бесплатно)

1. Создайте репозиторий на GitHub
2. Загрузите все файлы
3. Settings → Pages → Source: main branch
4. Сайт будет доступен по адресу: `https://username.github.io/repository-name`

### Netlify (бесплатно)

1. Зарегистрируйтесь на [Netlify](https://www.netlify.com/)
2. Перетащите папку проекта в Netlify
3. Получите бесплатный домен или привяжите свой

### Vercel (бесплатно)

1. Зарегистрируйтесь на [Vercel](https://vercel.com/)
2. Импортируйте проект из GitHub
3. Автоматический деплой при каждом коммите

## 🔧 Технологии

- **HTML5** - структура
- **CSS3** - стилизация и анимации
- **JavaScript (ES6)** - интерактивность
- **Font Awesome** - иконки

## 📱 Адаптивность

Сайт оптимизирован для:
- 📱 Мобильные устройства (< 480px)
- 📱 Планшеты (481px - 768px)
- 💻 Десктопы (> 768px)

## ⚡ Оптимизация

### Производительность

- Минимизируйте CSS и JS файлы для production
- Используйте сжатые изображения (WebP формат)
- Включите кэширование на сервере
- Используйте CDN для библиотек

### SEO

Добавьте в `<head>` section:

```html
<!-- Meta Tags -->
<meta name="description" content="Ваше описание">
<meta name="keywords" content="градостроительство, портфолио, архитектура">
<meta name="author" content="Ваше имя">

<!-- Open Graph -->
<meta property="og:title" content="Ваше имя - Портфолио">
<meta property="og:description" content="Описание">
<meta property="og:image" content="preview.jpg">
<meta property="og:url" content="https://your-domain.com">

<!-- Twitter Card -->
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:title" content="Ваше имя - Портфолио">
<meta name="twitter:description" content="Описание">
<meta name="twitter:image" content="preview.jpg">
```

## 🐛 Известные проблемы и решения

### Проблема: Иконки Font Awesome не загружаются

**Решение:** Проверьте интернет-соединение или скачайте Font Awesome локально.

### Проблема: Анимации не работают на мобильных

**Решение:** Это может быть связано с производительностью устройства. Рассмотрите упрощение анимаций для мобильных.

## 📝 Лицензия

Этот проект создан в образовательных целях и может быть свободно использован и модифицирован.

## 🤝 Содействие

Если вы хотите улучшить этот проект:

1. Fork репозиторий
2. Создайте ветку для новой функции
3. Сделайте commit изменений
4. Создайте Pull Request

## 📞 Поддержка

Если у вас возникли вопросы:
- Создайте Issue в репозитории
- Напишите на email: anna.arkhitektova@email.com

## 🎓 Использование в образовательных целях

Этот проект отлично подходит для:
- Студентов архитектуры и градостроительства
- Дизайнеров городской среды
- Ландшафтных архитекторов
- Урбанистов

## 🔄 История версий

### v1.0.0 (2024)
- Первый релиз
- 6 примеров проектов
- Адаптивный дизайн
- Фильтрация портфолио
- Контактная форма

## 📚 Дополнительные ресурсы

- [Font Awesome Icons](https://fontawesome.com/icons)
- [CSS Gradient Generator](https://cssgradient.io/)
- [Color Palette Generator](https://coolors.co/)
- [Image Optimization](https://tinypng.com/)
- [HTML5 Boilerplate](https://html5boilerplate.com/)

---

Создано с ❤️ для студентов градостроительства
