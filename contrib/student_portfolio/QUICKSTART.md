# Быстрый старт 🚀

Простое руководство по запуску сайта-портфолио студента градостроительства.

## Шаг 1: Проверка файлов

Убедитесь, что у вас есть все необходимые файлы:

```
student_portfolio/
├── index.html
├── css/
│   └── style.css
├── js/
│   └── script.js
├── images/        (создайте эту папку для своих изображений)
├── projects/
│   └── projects-info.md
├── README.md
└── QUICKSTART.md
```

## Шаг 2: Открыть сайт

### Вариант А: Просто открыть в браузере

1. Найдите файл `index.html`
2. Двойной клик по файлу
3. Сайт откроется в браузере по умолчанию

### Вариант Б: Использовать локальный сервер (рекомендуется)

**Python (если установлен):**
```bash
cd student_portfolio
python -m http.server 8000
```

Откройте браузер: `http://localhost:8000`

**Node.js (если установлен):**
```bash
npm install -g http-server
cd student_portfolio
http-server
```

**PHP (если установлен):**
```bash
cd student_portfolio
php -S localhost:8000
```

### Вариант В: VS Code Live Server

1. Откройте папку в VS Code
2. Установите расширение "Live Server"
3. Правый клик на `index.html` → "Open with Live Server"

## Шаг 3: Персонализация

### Быстрая персонализация (10 минут)

1. **Измените имя и описание:**
   - Откройте `index.html`
   - Найдите секцию `<section id="home" class="hero">`
   - Измените текст в `<h1>` и `<p>`

2. **Обновите контакты:**
   - Найдите `<section id="contact">`
   - Измените email, телефон, адрес

3. **Добавьте свои ссылки:**
   - Найдите `<div class="social-links">`
   - Замените `href="#"` на ваши ссылки

### Полная персонализация (1-2 часа)

См. подробное руководство в [README.md](README.md)

## Шаг 4: Добавить свои проекты

### Подготовка изображений

1. Создайте папку `images` если её нет
2. Добавьте изображения ваших проектов
3. Рекомендуемый размер: 800x600px
4. Оптимизируйте изображения на [tinypng.com](https://tinypng.com)

### Добавление проекта

В `index.html`, найдите `<div class="portfolio-grid">` и добавьте:

```html
<div class="portfolio-item" data-category="urban">
    <div class="portfolio-image">
        <img src="images/my-project.jpg" alt="Мой проект">
        <div class="portfolio-overlay">
            <h3>Название проекта</h3>
            <p>Краткое описание</p>
            <a href="#" class="view-project" data-project="7">
                <i class="fas fa-eye"></i> Подробнее
            </a>
        </div>
    </div>
    <div class="portfolio-info">
        <h4>Название проекта</h4>
        <p class="project-type">Тип проекта | 2024</p>
    </div>
</div>
```

В `js/script.js`, добавьте информацию о проекте:

```javascript
const projects = {
    // ... существующие проекты
    7: {
        title: 'Ваш проект',
        category: 'Градостроительство',
        year: '2024',
        description: 'Описание...',
        challenge: 'Задача...',
        solution: 'Решение...',
        features: ['Особенность 1', 'Особенность 2'],
        tools: 'AutoCAD, SketchUp'
    }
};
```

## Шаг 5: Публикация в интернете

### GitHub Pages (бесплатно, 5 минут)

1. Создайте аккаунт на [GitHub](https://github.com)
2. Создайте новый репозиторий с именем `your-username.github.io`
3. Загрузите все файлы проекта
4. Перейдите в Settings → Pages
5. Выберите branch: main
6. Сохраните

Ваш сайт будет доступен по адресу: `https://your-username.github.io`

### Netlify (бесплатно, 2 минуты)

1. Зарегистрируйтесь на [Netlify](https://www.netlify.com)
2. Перетащите папку проекта в окно браузера
3. Готово! Получите ссылку на сайт

## Частые вопросы

### Не загружаются иконки
- Проверьте интернет-соединение
- Font Awesome загружается через CDN

### Не работает форма отправки
- Текущая форма использует JavaScript alert
- Для реальной отправки см. раздел "Настройка контактной формы" в README.md

### Сайт выглядит по-другому на мобильном
- Это нормально! Сайт адаптивный
- Проверьте на разных устройствах

### Хочу изменить цвета
- Откройте `css/style.css`
- Измените переменные в `:root`

## Полезные ссылки

- 📖 [Полная документация](README.md)
- 🎨 [Генератор цветовых схем](https://coolors.co)
- 🖼️ [Оптимизация изображений](https://tinypng.com)
- ✨ [Иконки Font Awesome](https://fontawesome.com/icons)
- 📧 [EmailJS для формы](https://www.emailjs.com)

## Нужна помощь?

Создайте Issue в репозитории или напишите на почту.

---

Удачи с вашим портфолио! 🎉
