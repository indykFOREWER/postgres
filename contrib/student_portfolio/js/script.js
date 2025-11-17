// ============================
// Mobile Navigation
// ============================
const hamburger = document.querySelector('.hamburger');
const navMenu = document.querySelector('.nav-menu');
const navLinks = document.querySelectorAll('.nav-link');

hamburger.addEventListener('click', () => {
    hamburger.classList.toggle('active');
    navMenu.classList.toggle('active');
});

navLinks.forEach(link => {
    link.addEventListener('click', () => {
        hamburger.classList.remove('active');
        navMenu.classList.remove('active');
    });
});

// ============================
// Smooth Scrolling & Active Nav
// ============================
const sections = document.querySelectorAll('section[id]');

function scrollActive() {
    const scrollY = window.pageYOffset;

    sections.forEach(section => {
        const sectionHeight = section.offsetHeight;
        const sectionTop = section.offsetTop - 100;
        const sectionId = section.getAttribute('id');
        const navLink = document.querySelector(`.nav-menu a[href*="${sectionId}"]`);

        if (navLink) {
            if (scrollY > sectionTop && scrollY <= sectionTop + sectionHeight) {
                navLink.classList.add('active');
            } else {
                navLink.classList.remove('active');
            }
        }
    });
}

window.addEventListener('scroll', scrollActive);

// ============================
// Portfolio Filter
// ============================
const filterBtns = document.querySelectorAll('.filter-btn');
const portfolioItems = document.querySelectorAll('.portfolio-item');

filterBtns.forEach(btn => {
    btn.addEventListener('click', () => {
        // Remove active class from all buttons
        filterBtns.forEach(b => b.classList.remove('active'));
        // Add active class to clicked button
        btn.classList.add('active');

        const filterValue = btn.getAttribute('data-filter');

        portfolioItems.forEach(item => {
            const category = item.getAttribute('data-category');

            if (filterValue === 'all') {
                item.style.display = 'block';
                item.style.animation = 'fadeIn 0.5s ease';
            } else {
                if (category.includes(filterValue)) {
                    item.style.display = 'block';
                    item.style.animation = 'fadeIn 0.5s ease';
                } else {
                    item.style.display = 'none';
                }
            }
        });
    });
});

// ============================
// Project Modal
// ============================
const modal = document.getElementById('projectModal');
const modalBody = document.getElementById('modalBody');
const modalClose = document.querySelector('.modal-close');
const viewProjectBtns = document.querySelectorAll('.view-project');

// Project data
const projects = {
    1: {
        title: 'Реконструкция исторического района',
        category: 'Городское планирование',
        year: '2024',
        description: 'Комплексный проект реконструкции исторического района города с сохранением культурного наследия и адаптацией под современные потребности.',
        challenge: 'Основной вызов проекта заключался в балансировании между сохранением исторического облика района и внедрением современной инфраструктуры. Необходимо было улучшить качество жизни резидентов, не нарушая архитектурную целостность.',
        solution: 'Разработан мастер-план с зонированием территории на зоны активного развития и зоны строгой охраны. Предложена концепция "умной реконструкции" с использованием подземной инфраструктуры и минимальным вмешательством в исторические фасады.',
        features: [
            'Генеральный план территории 45 га',
            'Пешеходные маршруты и велодорожки',
            'Интеграция современного транспорта',
            'Благоустройство общественных пространств',
            'Сохранение 87% исторических зданий',
            'Новые парковые зоны 8 га'
        ],
        tools: 'AutoCAD, SketchUp, Photoshop, ArcGIS'
    },
    2: {
        title: 'Парк "Зелёный коридор"',
        category: 'Ландшафтный дизайн',
        year: '2024',
        description: 'Проект создания линейного парка вдоль заброшенной железнодорожной ветки протяженностью 3.5 км, соединяющего несколько районов города.',
        challenge: 'Территория представляла собой заброшенную промзону с нарушенным почвенным покровом и отсутствием зелёных насаждений. Требовалось создать многофункциональное общественное пространство, связывающее разрозненные городские районы.',
        solution: 'Концепция "зелёного коридора" предполагает поэтапное развитие парка с использованием принципов экологической реабилитации. Создана система разнообразных зон: спортивных площадок, зон отдыха, детских игровых пространств и природных уголков.',
        features: [
            'Протяженность парка 3.5 км',
            '5 зон активного отдыха',
            'Велосипедные дорожки 4.2 км',
            'Высадка 2500+ деревьев и кустарников',
            'Система дождевых садов',
            'Места для воркаута и скейтпарк'
        ],
        tools: 'AutoCAD, Lumion, Photoshop, QGIS'
    },
    3: {
        title: 'Транспортный хаб "Северный"',
        category: 'Городское планирование',
        year: '2023',
        description: 'Мультимодальный транспортный узел, интегрирующий железнодорожный вокзал, автовокзал, метро и коммерческую застройку.',
        challenge: 'Необходимость организации эффективного пассажиропотока между различными видами транспорта при ограниченной площади участка. Требовалась интеграция с существующей городской тканью и минимизация негативного воздействия на окружающую среду.',
        solution: 'Разработана концепция многоуровневого хаба с вертикальным разделением транспортных потоков. Подземные уровни отданы под метро и парковки, наземный уровень - пешеходная зона с торговлей, верхние уровни - вокзалы и офисные помещения.',
        features: [
            'Пропускная способность 50 000 чел/день',
            'Интеграция 4 видов транспорта',
            'Площадь комплекса 85 000 м²',
            'Парковка на 1200 машиномест',
            'Коммерческие площади 15 000 м²',
            'Зеленая крыша 4500 м²'
        ],
        tools: 'AutoCAD, Revit, SketchUp, V-Ray'
    },
    4: {
        title: 'Набережная "Речная жизнь"',
        category: 'Общественное пространство',
        year: '2023',
        description: 'Проект благоустройства набережной реки с созданием современного общественного пространства для отдыха и досуга горожан.',
        challenge: 'Набережная долгое время была отрезана от города промышленными объектами и находилась в запущенном состоянии. Требовалось вернуть городу доступ к реке и создать привлекательное общественное пространство.',
        solution: 'Концепция "оживления набережной" включает создание многоуровневой пешеходной зоны с разнообразными функциями: зонами отдыха, спортивными площадками, кафе и культурными объектами. Особое внимание уделено связи с водой и экологическим аспектам.',
        features: [
            'Протяженность набережной 2.8 км',
            'Пешеходные променады 3 уровня',
            'Площадки для мероприятий',
            'Велодорожки и беговые дорожки',
            'Пирсы и причалы для лодок',
            'Амфитеатр на 500 мест'
        ],
        tools: 'AutoCAD, SketchUp, Lumion, Illustrator'
    },
    5: {
        title: 'Умный район будущего',
        category: 'Smart City',
        year: '2024',
        description: 'Концептуальный проект жилого района нового поколения с интеграцией умных технологий и принципов устойчивого развития.',
        challenge: 'Создание модели городского района, который будет актуален через 20-30 лет. Необходимо было предусмотреть гибкость развития, экологичность и высокое качество жизни при оптимальном использовании ресурсов.',
        solution: 'Разработана концепция "умного экорайона" с нулевым углеродным следом. Район проектируется как самодостаточная система с возобновляемой энергетикой, умным управлением ресурсами, развитой системой общественного транспорта и зелёной инфраструктурой.',
        features: [
            'Площадь района 250 га',
            'Население 25 000 человек',
            'Возобновляемая энергия 100%',
            'Умная транспортная система',
            'Вертикальные фермы',
            'Цифровые двойники зданий',
            'Зеленые насаждения 40% территории'
        ],
        tools: 'Rhino, Grasshopper, ArcGIS, Photoshop, After Effects'
    },
    6: {
        title: 'Пешеходная зона центра',
        category: 'Городское планирование',
        year: '2023',
        description: 'Трансформация центральных улиц города в пешеходные зоны с созданием комфортной среды для людей и развития уличной жизни.',
        challenge: 'Центр города был перегружен автомобильным трафиком, что снижало качество общественных пространств и привлекательность исторического центра. Необходимо было перераспределить транспортные потоки без создания коллапса.',
        solution: 'Поэтапная стратегия пешеходизации с созданием альтернативных маршрутов для транспорта, развитием общественного транспорта и велоинфраструктуры. Благоустройство улиц с акцентом на удобство пешеходов, озеленение и создание точек притяжения.',
        features: [
            'Пешеходная зона 1.2 км²',
            'Реконструкция 8 улиц',
            'Новые площади и скверы',
            'Велодорожки 6 км',
            'Уличная мебель и освещение',
            'Летние кафе и террасы',
            'Снижение трафика на 65%'
        ],
        tools: 'AutoCAD, SketchUp, Illustrator, InDesign'
    }
};

viewProjectBtns.forEach(btn => {
    btn.addEventListener('click', (e) => {
        e.preventDefault();
        const projectId = btn.getAttribute('data-project');
        const project = projects[projectId];

        modalBody.innerHTML = `
            <h2>${project.title}</h2>
            <p class="project-meta">${project.category} | ${project.year}</p>

            <div class="modal-section">
                <h3>Описание проекта</h3>
                <p>${project.description}</p>
            </div>

            <div class="modal-section">
                <h3>Задача</h3>
                <p>${project.challenge}</p>
            </div>

            <div class="modal-section">
                <h3>Решение</h3>
                <p>${project.solution}</p>
            </div>

            <div class="modal-section">
                <h3>Ключевые характеристики</h3>
                <ul class="features-list">
                    ${project.features.map(feature => `<li>${feature}</li>`).join('')}
                </ul>
            </div>

            <div class="modal-section">
                <h3>Использованные инструменты</h3>
                <p class="tools-list">${project.tools}</p>
            </div>
        `;

        // Add styles for modal content
        const style = document.createElement('style');
        style.textContent = `
            .modal-section {
                margin: 2rem 0;
            }
            .modal-section h3 {
                color: var(--primary-color);
                margin-bottom: 1rem;
                font-size: 1.3rem;
            }
            .modal-section p {
                color: var(--text-light);
                line-height: 1.8;
            }
            .project-meta {
                color: var(--secondary-color);
                font-weight: 600;
                margin-bottom: 2rem;
            }
            .features-list {
                list-style: none;
                padding-left: 0;
            }
            .features-list li {
                padding: 0.5rem 0;
                padding-left: 2rem;
                position: relative;
                color: var(--text-light);
            }
            .features-list li::before {
                content: '▸';
                position: absolute;
                left: 0;
                color: var(--secondary-color);
                font-weight: bold;
            }
            .tools-list {
                background-color: var(--bg-light);
                padding: 1rem;
                border-radius: 8px;
                font-weight: 600;
                color: var(--primary-color);
            }
        `;
        document.head.appendChild(style);

        modal.style.display = 'block';
        document.body.style.overflow = 'hidden';
    });
});

modalClose.addEventListener('click', () => {
    modal.style.display = 'none';
    document.body.style.overflow = 'auto';
});

window.addEventListener('click', (e) => {
    if (e.target === modal) {
        modal.style.display = 'none';
        document.body.style.overflow = 'auto';
    }
});

// ============================
// Contact Form
// ============================
const contactForm = document.getElementById('contactForm');

contactForm.addEventListener('submit', (e) => {
    e.preventDefault();

    const name = document.getElementById('name').value;
    const email = document.getElementById('email').value;
    const subject = document.getElementById('subject').value;
    const message = document.getElementById('message').value;

    // Here you would normally send the form data to a server
    // For now, we'll just show an alert
    alert(`Спасибо за ваше сообщение, ${name}! Я свяжусь с вами в ближайшее время.`);

    // Reset form
    contactForm.reset();
});

// ============================
// Scroll Animations
// ============================
const observerOptions = {
    threshold: 0.1,
    rootMargin: '0px 0px -100px 0px'
};

const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.style.animation = 'fadeInUp 0.8s ease forwards';
            observer.unobserve(entry.target);
        }
    });
}, observerOptions);

// Observe portfolio items
portfolioItems.forEach(item => {
    observer.observe(item);
});

// Observe skill items
const skillItems = document.querySelectorAll('.skill-item');
skillItems.forEach(item => {
    observer.observe(item);
});

// ============================
// Navbar Background on Scroll
// ============================
const navbar = document.querySelector('.navbar');

window.addEventListener('scroll', () => {
    if (window.scrollY > 50) {
        navbar.style.backgroundColor = 'rgba(255, 255, 255, 1)';
        navbar.style.boxShadow = '0 2px 20px rgba(0, 0, 0, 0.1)';
    } else {
        navbar.style.backgroundColor = 'rgba(255, 255, 255, 0.98)';
        navbar.style.boxShadow = '0 5px 15px rgba(0, 0, 0, 0.1)';
    }
});

// ============================
// Animate Skill Bars on Scroll
// ============================
const skillBars = document.querySelectorAll('.skill-progress');

const skillObserver = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            const width = entry.target.style.width;
            entry.target.style.width = '0';
            setTimeout(() => {
                entry.target.style.width = width;
            }, 100);
            skillObserver.unobserve(entry.target);
        }
    });
}, observerOptions);

skillBars.forEach(bar => {
    skillObserver.observe(bar);
});

// ============================
// Initialize
// ============================
document.addEventListener('DOMContentLoaded', () => {
    // Add initial animations
    const heroContent = document.querySelector('.hero-content');
    if (heroContent) {
        heroContent.style.opacity = '0';
        setTimeout(() => {
            heroContent.style.opacity = '1';
        }, 100);
    }

    // Smooth scroll for all anchor links
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                const offsetTop = target.offsetTop - 80;
                window.scrollTo({
                    top: offsetTop,
                    behavior: 'smooth'
                });
            }
        });
    });
});
