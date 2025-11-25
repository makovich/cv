#set document(
  title: "Paul Makovich - resume - software engineer generalist",
)

#set page(
  paper: "a4",
  margin: (x: 1.5cm, y: 1cm),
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

#show title: set block(
  below: 5pt,
  inset: (top: 0.7em),
  // fill: luma(200),
)
#show title: set text(
  font: "Ubuntu",
  size: 25pt,
  fill: red,
)

#let gr = it => text(
  fill: luma(200),
  // style: "italic",
  [#it]
)

#title("Paul Makovich")
#text(fill: gray)[
  #h(0.6pt)
  Minsk, Belarus
]

#columns(2, gutter: 0%)[
  #show link: underline
  #show link: set underline(offset: 2pt)
  #show link: set text(fill: blue.lighten(10%))

  #grid(
    columns: 2,
    gutter: 8pt,
    inset: (left: 0.4em),
    gr[Blog:], [https://mkvch.pgs.sh/],
    gr[Projects:], [https://github.com/makovich],
  )

  #colbreak()

  #grid(
    columns: 2,
    gutter: 8pt,
    inset: (left: 0.4em),
    gr[Telegram:], [#link("https://t.me/belarustianin")[\@belarustianin]],
    gr[LinkedIn:], [#link("https://www.linkedin.com/in/belarustianin")[in/belarustianin]],
    gr[Email:], [#link("mailto:pavelmakovich+cv-ru\@gmail.com")[pavelmakovich\@gmail.com]],
    // gr[Mobile:], [+375 29 3 567 443],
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

#show par: set par(justify: false)
#show par: it => pad(left: 0.4em, it)

= About me

Seasoned Software Engineer (generalist) with deep, hands-on expertise
across systems and web development throughout the full SDLC.
I build reliable, high-performance software with Rust, Bash, C\#, JavaScript,
and any other language of choice, delivering end-to-end solutions
that scale from low-level systems to user-facing applications.
I solve hard technical problems and ship production-ready systems;
I design and maintain tooling, perform Linux administration,
manage networking and virtualization, and have a passion for embedded systems.


// Seasoned Software Engineer (generalist) with deep, hands-on expertise across systems and web development throughout the full SDLC. I build reliable, high-performance software with Rust, Bash, C\#, JavaScript, and any other language of choice, delivering end-to-end solutions that scale from low-level systems to user-facing applications. I solve hard technical problems and ship production-ready systems; I design and maintain tooling, perform Linux administration, manage networking and virtualization, and have a passion for embedded systems.

= Open Source Projects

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
  "Cross-platform TUI password manager implemented in Rust.",
)

#prj(
  "kdbx4", "https://github.com/makovich/kdbx4",
  "KeePass KDBX4 file format reading library in Rust.",
)

#prj(
  "inliners", "https://github.com/makovich/inliners",
  "Cross-platform CLI tool that inline images, CSS, JavaScript and more into a single HTML web page.",
)

#prj(
  "bkp", "https://github.com/makovich/bkp",
  "Configuration management helper for Alpine Linux lbu that lets commit every config update to the Git.",
)

#prj(
  "alp", "https://github.com/makovich/alp",
  "Fancy QEMU wrapper for Alpine Linux that lets you spin a virtual machine in few seconds.",
)

#prj(
  "Multi host Docker w/ WireGuard", "https://mkvch.pgs.sh/barges-of-serfs",
  "Overlay network without any centralized store or coordinator.",
)

#prj(
  "Micro containers on Musl based Mono", "https://github.com/makovich/musl-mono-microcontainer",
  "POC example of how to build Docker image from scratch for dotnet web application.",
)

#prj(
  "Set of HTTP/2 ready Docker images", "https://github.com/makovich/alpine-s6-serf-nghttpx",
  "Alpine Linux, S6-Overlay, ingress via nghttpx, Let’s Encrypt.",
)


= Education

#let edu(title, period, prof, thesis) = block(
  // fill: luma(230),
  spacing: 1.2em,
  inset: (left: 0.4em),
)[
  #h3[
    #title \
    #text(size: 10pt, fill: gray.darken(20%), [#period])
  ]
  #grid(
    columns: 1,
    gutter: 7pt,
    inset: (left: 0.4em),
    [#prof],
    block(inset: (left: 1em))[#gr[_Thesis:_ ] #thesis]
  )
]

#edu(
  "Belarusian State University of Informatics and Radioelectronics",
  "2003 ... 2006", "B.Sc. in Software Engineering",
  "Database requests caching with Enterprise JavaBeans.",
)

#edu(
  "The Minsk State Higher Radio Technical College",
  "1999 ... 2003", "B.Tech. in Design and production of radio electronics",
  "Sound card based standard audio frequency signals generator.",
)

#pagebreak()

= Working Experience #text(fill: gray, size: .8em)[selected positions]

#let job(title, period, ..body) = block(
  // fill: luma(230),
  spacing: 1.2em,
  // below: 1.5em,
  inset: (left: 0.4em),
)[
  #h3[
    #title \
    #text(size: 10pt, fill: gray.darken(20%), [#period])
  ]
  #grid(
    columns: (1fr, 6fr),
    gutter: 7pt,
    inset: (left: 0.4em),
    ..body
  )
]

#let gr = it => text(
  fill: luma(200),
  // style: "italic",
  size: 0.9em,
  [#it]
)

#job(
  "Self-employed", "Jan 2018 ... Present",
  gr[Summary], [Small to medium projects mostly in Rust, C\#, JavaScript. Tools, websites, one-off ideas.],
)

#job(
  "Athlinks", "Jan 2015 ... Jan 2017",
  gr[Summary], [
    Integrating two platforms (Athlinks and Chronotrack): aligning their domain models with Domain-Driven Design (DDD) principles. \
    Set up Continuous Integration pipeline for .NET and JavaScript apps, defining team branching model. \
    Migrating from “JS as an extension of server-side generated HTML” to “JS as a first class citizen SPA”. \
    Shared accounts of two platforms by utilizing invitations model. \
    Email notifications subsystem. \
    Sitemap generation tool for millions of URLs to be indexed by search engines. \
  ],
  gr[Job Position], [Software Engineer],
  gr[Technologies], [Full .Net and JavaScript stacks (ASP.NET MVC, WebAPI, ReactJS, HTML5), Microsoft SQL Server, MongoDB, Neo4j, RabbitMQ, Windows Services, Jenkins, Octopus Deploy],
)

#job(
  "Altoros", "beg. 2014 ... end. 2014",
  gr[Summary], [
    Company’s internal SharePoint projects (reporting, data analysis with SQL). \
    In-house caching proxy for weather forecast providers for Sensio AS (asp.net web api, mobile html5). \
    Company’s intranet site for salary payments displaying (asp.net mvc, sql compact, active directory, twitter bootstrap, handsontable). \
    Software estimation on presales activities. \
  ],
  gr[Job Position], [Software Engineer],
)

#job(
  "Freelance", "Apr 2013 ... Sep 2013",
  gr[Project], [_Optoviq.ru_],
  gr[Summary], [
    Showcase SPA of Sadovod shopping mall. \
  ],
  gr[Job Position], [Software Developer],
  gr[Team], [3],
  gr[Technologies], [ASP.NET Web API, AngularJS, EF5, MS SQL Server 2012],
)

#job(
  "Intetics, Co", "beg. 2012 ... end. 2012",
  gr[Project], [_Accelify_],
  gr[Summary], [
    Set of education management tools designed for maximizing Medicaid reimbursements. \
  ],
  gr[Job Position], [Software Maintenance Engineer],
  gr[Team], [10],
  gr[Technologies], [ASP.NET WebForms, NHibernate, MS SQL Server],
)

#job(
  "RealStock", "mid. 2007 ... end. 2008",
  gr[Summary], [
    UI design and coding Quoch Lite—user friendly stock monitor app (.NET 2.0, GDI+, WinApi). \
    Web-app for managing insurance contracts (project coordinator, JavaScript developer). \
    Adobe Flex based social network prototype (project coordinator). \
  ],
)

#job(
  "Minsk Tractor Works", "2007",
  gr[Summary], [
    Internal projects maintenance and development. \
  ],
  gr[Technologies], [Visual FoxPro, ODBC, SQL, OLE components],
)
