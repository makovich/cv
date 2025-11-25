#set document(
  title: "Павел Макович - инженер-программист",
)

#set page(
  paper: "a4",
  margin: 1.5cm,
  header: none,
  footer: none,
)

#let red = rgb("#800000")
#set text(font: "Corbel")

#let h3(body) = heading(level: 3, text(size: 13pt, [#body]))

// #show par: set block(inset: (left: 2cm))
// #show par: it => block(inset: (left: 4pt), it)

// #show par: it => pad(left: 4pt, it)

#show heading.where(level: 1): it => block(above: 2.5em, upper(it))
#show heading: set text(
  font: "Ubuntu",
  weight: "regular",
  fill: red,
)

#show title: set block(below: 5pt)
#show title: set text(
  font: "Ubuntu",
  size: 25pt,
  fill: red,
)

#let gr = it => text(
  fill: luma(133),
  style: "italic",
  [#it]
)

#title("Павел Макович")
#text(fill: gray)[
  #h(0.6pt)
  Минск, Беларусь
]

#columns(2, gutter: 0%)[
  #show link: underline
  #show link: set underline(offset: 2pt)
  #show link: set text(fill: blue.lighten(10%))

  #grid(
    columns: 2,
    gutter: 8pt,
    inset: (left: 0.4em),
    gr[Блог:], [https://mkvch.pgs.sh/],
    gr[Проекты:], [https://github.com/makovich],
  )

  #colbreak()

  #grid(
    columns: 2,
    gutter: 8pt,
    inset: (left: 0.4em),
    gr[Линкедин:], [#link("https://www.linkedin.com/in/belarustianin")[in/belarustianin]],
    gr[Телеграм:], [#link("https://t.me/belarustianin")[\@belarustianin]],
    gr[Почта:], [#link("mailto:pavelmakovich+cv-ru\@gmail.com")[pavelmakovich\@gmail.com]],
    // gr[Телефон:], [+375 29 3 567 443],
  )
]

// #columns(2)[
//   #stack(dir: ttb)[
//     / Email: #link("mailto:pavelmakovich\@gmail.com")[pavelmakovich\@gmail.com] \
//     / Blog: https://mkvch.pgs.sh/ \
//     / Projects: https://github.com/makovich \
//     #colbreak()
//     / LinkedIn: https://www.linkedin.com/in/belarustianin \
//     / Telegram: \@belarustianin \
//     / Mobile: +375 29 3 567 443 \
//   ]
// ]
//

#let p(it) = pad(left: 0.4em, par(
  first-line-indent: (amount: 1em, all: true),
  spacing: 0.65em,
  justify: true,
  it
))

#show par: set par(justify: true)
#show par: it => pad(left: 0.4em, it)

= Обо мне

Программист-универсал с актуальным и глубоким опытом в системном
и веб программировании на всех стадиях жизненного цикла разработки ПО.
Занимаюсь созданием надёжного и высокопроизводительного программного обеспечения
на любых платформах и языках программирования включая Rust, Bash, C\#, JavaScript
на всех уровнях начиная с проектирования системы в соответствии с требованиями масштаба
и заканчивая приложениями конечных потребителей. Администрирую Linux системы.
Разрешаю сложные технические проблемы.


// Seasoned Software Engineer (generalist) with deep, hands-on expertise across systems and web development throughout the full SDLC. I build reliable, high-performance software with Rust, Bash, C\#, JavaScript, and any other language of choice, delivering end-to-end solutions that scale from low-level systems to user-facing applications. I solve hard technical problems and ship production-ready systems; I design and maintain tooling, perform Linux administration, manage networking and virtualization, and have a passion for embedded systems.

= Проекты

#let prj(title, href, desc) = block(
  // fill: luma(230),
  spacing: 1.2em,
  inset: (left: 0.4em),
)[
  #h3[#title #link(href, gr[›››])]
  #desc
]

#prj(
  "kp", "https://github.com/makovich/kp",
  "Кроссплатформенный TUI менеджер паролей.",
)

#prj(
  "kdbx4", "https://github.com/makovich/kdbx4",
  "Чтение KDBX4 формата KeePass.",
)

#prj(
  "inliners", "https://github.com/makovich/inliners",
  "Base64-встраивание картинок, CSS, JavaScript и других ресурсов в HTML.",
)

#prj(
  "bkp", "https://github.com/makovich/bkp",
  "Хранение истории реконфигурирования Alpine Linux LBU в Git.",
)

#prj(
  "alp", "https://github.com/makovich/alp",
  "QEMU обёртка для быстрого старта Alpine Linux.",
)

#prj(
  "Multi host Docker w/ WireGuard", "https://mkvch.pgs.sh/barges-of-serfs",
  "Децентрализованный оверлей контейнеров на нескольких хост машинах.",
)

#prj(
  "Micro containers on Musl based Mono", "https://github.com/makovich/musl-mono-microcontainer",
  "Сборка образа dotnet веб-приложения FROM scratch",
)

#prj(
  "Set of HTTP/2 ready Docker images", "https://github.com/makovich/alpine-s6-serf-nghttpx",
  "Alpine Linux, S6-Overlay, ingress via nghttpx, Let’s Encrypt.",
)


= Образование

#let edu(title, period, prof, thesis) = block(
  // fill: luma(230),
  spacing: 1.2em,
  inset: (left: 0.4em),
)[
  #h3[
    #title \
    #text(size: 10pt, fill: gray, [#period])
  ]
  #grid(
    columns: 1,
    gutter: 7pt,
    inset: (left: 0.4em),
    [#prof],
    [Проект: «#thesis»]
  )
]

#edu(
  "Белорусский государственный университет информатики и радиоэлектроники",
  "2003 ... 2006", "Программное обеспечение информационных технологий, инженер-программист",
  "Кеширование запросов к БД с помощью Enterprise JavaBeans",
)

#edu(
  "Минский государственный высший радиотехнический колледж",
  "1999 ... 2003", "Проектирование и производство радиоэлектронных средств, техник-технолог",
  "Генератор стандартных сигналов звуковых частот на базе ПК",
)

#pagebreak()

= Опыт работы #text(fill: gray, size: .8em)[избранные позиции]


#let job(title, period, ..body) = block(
  // fill: luma(230),
  spacing: 1.2em,
  below: 1.5em,
  inset: (left: 0.4em),
)[
  #h3[
    #title \
    #text(size: 12pt, fill: gray, [#lower(period)])
  ]
  #grid(
    columns: (1fr, 5fr),
    gutter: 7pt,
    inset: (left: 0.4em),
    ..body
  )
]

#job(
  "Athlinks", "январь 2015 ... январь 2017",
  [Коротко], [
    Интеграция платформ _Athlinks_ и _Chronotrack_ с применением идей и принципов DDD. \
    Создание CI/CD конвейера для .NET и Node.js, определение стратегии ветвления. \
    Миграция JavaScript приложения как дополнения к server-side HTML в SPA. \
    Объединене двух систем аккаунтов с использованием модели «приглашений». \
    Система массовой рассылки почты. \
    Инструмент генерации карты сайта (sitemap) для миллионов URL. \
  ],
  [Функция], [Ведущий инженер-программист],
  [Технологии], [.NET и JavaScript стек (ASP.NET MVC и Web API, ReactJS, HTML5), Microsoft SQL Server, MongoDB, Neo4j, RabbitMQ, Windows Services, Jenkins, Octopus Deploy.],
)

#job(
  "Altoros", "начало 2014 ... конец 2014",
  [Коротко], [
    Внутренние проекты компании на SharePoint (отчёты, SQL-аналитика). \
    Кеширующий прокси для различных провайдеров погоды Sensio AS (ASP.NET Web API, верстка дружественная к мобильным устройствам). \
    Интранет сайт для отображения расчётников (ASP.NET MVC, Twitter Bootstrap, Handsontable, SQL Compact, Active Directory). \
    Участие в пресейл оценке проектов. \
  ],
  [Функция], [Ведущий инженер-программист],
)

#job(
  "Freelance", "апрель 2013 ... сентябрь 2013",
  [Проект], [_Optoviq.ru_],
  [Коротко], [
    Single Page Application (SPA) для торгового рынка «Садовод». \
  ],
  [Функция], [Инженер-программист],
  [Группа], [3 человека],
  [Технологии], [ASP.NET Web API, AngularJS, EF5, MS SQL Server 2012],
)

#job(
  "Intetics, Co", "начало 2012 ... конец 2012",
  [Проект], [_Accelify_],
  [Коротко], [
    Линейка продуктов для работы с государственной программой Medicaid. \
  ],
  [Функция], [Инженер-программист, поддержка кода],
  [Группа], [10 человек],
  [Технологии], [ASP.NET WebForms, NHibernate, MS SQL Server],
)

#job(
  "RealStock", "середина 2007 ... конец 2008",
  [Проект], [_Биржевой монитор_],
  [Коротко], [
    Дизайн, прототипирование и программирование GUI (.NET 2.0, GDI+, Windows API). \
    Веб-приложение для страховых агентов банков (координатор проекта, JavaScript front-end). \
    Прототипирование Adobe Flex социальной сети (координатор проекта). \
  ],
  [Функция], [Инженер-программист, поддержка кода],
)

#job(
  "Минский тракторный завод", "2007",
  [Коротко], [
    Внутренние проекты отдела АСУ. \
  ],
  [Технологии], [Visual FoxPro, ODBC, SQL, компоненты OLE],
)
