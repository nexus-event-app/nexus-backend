insert into guides (slug, category, title, description, content, title_ca, description_ca, content_ca,
                    title_en, description_en, content_en, keywords, keywords_ca, keywords_en,
                    published, published_at, created_at, updated_at)
values ('testing-y-qa',
        'HERRAMIENTAS',
        'Testing y QA: qué es, tipos de pruebas y cómo empezar',
        'Qué es el testing y QA, tipos de pruebas (unitarias, integración, E2E), tu primer test automatizado, cómo escribir un informe de error y cómo empezar en QA para tu primer empleo tech.',
        'Cada vez que una aplicación falla en producción, alguien se pregunta: «¿esto no se probó?». El **testing** es la parte del desarrollo que se encarga de que eso pase lo menos posible, y **QA** (*Quality Assurance*, aseguramiento de la calidad) es el perfil que lo cuida en el equipo. Saber probar tu código te hace mejor en cualquier puesto tech, y QA es además una de las puertas de entrada más habituales para conseguir tu primer empleo.

## Testing y QA: no son exactamente lo mismo

- **Testing:** comprobar que el software hace lo que debe. Es una actividad: ejecutar pruebas, encontrar errores y comprobar que se han arreglado.
- **QA:** cuidar la calidad de todo el proceso, no solo del resultado. Incluye definir qué se prueba y cuándo, revisar los requisitos antes de programar y ayudar a que el equipo cometa menos errores.

En el día a día se usan casi como sinónimos, y en las ofertas verás puestos de *QA tester*, *QA analyst* o *QA engineer*.

## Por qué se prueba el software

- **Un error es más barato cuanto antes se encuentra.** Arreglarlo mientras programas cuesta minutos; arreglarlo cuando ya lo usan miles de personas cuesta mucho más.
- **Las pruebas dan confianza para cambiar el código.** Si cambias algo y las pruebas siguen pasando, sabes que no has roto lo que ya funcionaba.
- **Las pruebas documentan.** Un buen test explica cómo debe comportarse el código mejor que muchos comentarios.

## Los tipos de pruebas que más vas a oír

### Según qué parte del sistema prueban

- **Unitarias:** prueban una pieza pequeña (una función o un componente) de forma aislada. Son rápidas y se escriben muchas.
- **De integración:** prueban que varias piezas funcionan bien juntas, por ejemplo tu backend con la base de datos o con una [API](/guias/que-es-una-api).
- **De extremo a extremo** (*end-to-end* o E2E): prueban la aplicación entera como la usaría una persona: abrir la web, rellenar un formulario y comprobar el resultado. Son las más realistas, pero también las más lentas.

Se suele hablar de la **pirámide de pruebas**: muchas unitarias en la base, menos de integración en el medio y unas pocas de extremo a extremo arriba.

### Según cómo se hacen

- **Manuales:** una persona sigue unos pasos y comprueba el resultado. Son imprescindibles para explorar y para lo que es difícil de automatizar.
- **Automatizadas:** un programa ejecuta las pruebas por ti, cada vez que cambias el código.

### Otras que aparecen en las ofertas

- **De regresión:** comprobar que lo que ya funcionaba sigue funcionando después de un cambio.
- **Exploratorias:** usar la aplicación sin guion, buscando qué puede fallar.
- **No funcionales:** rendimiento (¿aguanta muchas visitas?), seguridad y accesibilidad (¿la puede usar todo el mundo?).

## Tu primer test automatizado

Imagina una función que calcula el precio con descuento:

```javascript
export function precioConDescuento(precio, porcentaje) {
  if (porcentaje < 0 || porcentaje > 100) {
    throw new Error(''Porcentaje no válido'')
  }
  return precio - (precio * porcentaje) / 100
}
```

Así sería su prueba unitaria con Vitest (con Jest es casi igual):

```javascript
import { describe, expect, it } from ''vitest''
import { precioConDescuento } from ''./precios''

describe(''precioConDescuento'', () => {
  it(''aplica el descuento'', () => {
    expect(precioConDescuento(100, 20)).toBe(80)
  })

  it(''no cambia el precio sin descuento'', () => {
    expect(precioConDescuento(50, 0)).toBe(50)
  })

  it(''rechaza un porcentaje mayor que 100'', () => {
    expect(() => precioConDescuento(100, 150)).toThrow(''Porcentaje no válido'')
  })
})
```

Fíjate en que no solo se prueba el caso normal: también los **límites** (0 %) y los **casos de error** (150 %). Pensar en esos casos es la habilidad más importante de QA.

Las pruebas se ejecutan con un comando y te dicen qué pasa y qué falla:

```
$ npx vitest run
 ✓ precios.test.js (3 tests)
 Tests  3 passed (3)
```

## Cómo escribir un buen informe de error

Encontrar un error es la mitad del trabajo; la otra mitad es contarlo para que se pueda arreglar. Un buen informe (*bug report*) tiene:

- **Título claro:** «El botón Pagar no responde con tarjetas que caducan este mes».
- **Pasos para reproducirlo**, numerados y concretos.
- **Resultado esperado** y **resultado obtenido**.
- **Entorno:** navegador, sistema operativo, móvil o escritorio, versión de la aplicación.
- **Pruebas:** capturas, vídeo o mensajes de error.

Si otra persona puede reproducir el error siguiendo tus pasos sin preguntarte nada, el informe es bueno.

## Las herramientas que piden las ofertas junior

- **Gestión de pruebas y errores:** Jira, y a veces TestRail o Xray para organizar los casos de prueba.
- **Pruebas de API:** Postman o Bruno, para enviar peticiones y comprobar las respuestas.
- **Pruebas de extremo a extremo:** Playwright, Cypress o Selenium.
- **Pruebas unitarias:** Vitest o Jest en JavaScript, JUnit en Java, pytest en Python.
- **Git:** para trabajar con el código y las pruebas del equipo. Si te falta base, tienes la píldora de [Git y GitHub](/guias/git-y-github-para-principiantes).

## Cómo empezar en QA

1. **Aprende los conceptos:** tipos de pruebas, casos de prueba, ciclo de vida de un error.
2. **Practica pruebas manuales** en aplicaciones reales: elige una web que uses y escribe sus casos de prueba y los errores que encuentres.
3. **Aprende a probar una API** con Postman: peticiones, códigos de estado y validar respuestas.
4. **Automatiza:** empieza con Playwright o Cypress probando el flujo principal de una web, como registrarse o buscar.
5. **Súmalo a tu portfolio:** un repositorio con tus pruebas automatizadas, un README que explique qué pruebas y por qué, y algún informe de error de ejemplo. Te ayuda la píldora sobre [el portfolio que consigue entrevistas](/guias/portfolio-que-consigue-entrevistas).

## Cómo es la entrevista de QA

Suelen aparecer:

- **Preguntas de conceptos:** diferencia entre prueba unitaria y de integración, qué es una prueba de regresión, qué haces cuando encuentras un error.
- **Un ejercicio práctico:** «¿Cómo probarías este formulario de registro?». Valoran que pienses en casos normales, límites, errores, accesibilidad y seguridad.
- **Automatización:** en puestos de *QA engineer*, escribir o leer una prueba sencilla.

Para preparar el resto del proceso, tienes la píldora de [la primera entrevista técnica](/guias/como-preparar-tu-primera-entrevista-tecnica).

## En resumen

- **Testing es comprobar que el software funciona; QA es cuidar la calidad de todo el proceso.**
- **Pirámide de pruebas:** muchas unitarias, algunas de integración y pocas de extremo a extremo.
- **Prueba los límites y los errores**, no solo el caso normal.
- **Un buen informe de error** permite reproducirlo sin preguntar nada.
- **Para empezar:** pruebas manuales, API con Postman, automatización con Playwright o Cypress y un proyecto en tu portfolio.

## Preguntas frecuentes

### ¿Necesito saber programar para trabajar en QA?

Para empezar en QA manual, no siempre, pero ayuda mucho. Para QA automatizado, sí: necesitarás un lenguaje (JavaScript, Python o Java) para escribir las pruebas. Cada vez más ofertas piden algo de automatización, así que aprender a programar te abre muchas más puertas.

### ¿Es QA una buena puerta de entrada al sector tech?

Sí. Hay ofertas junior, se aprende cómo funciona un equipo de desarrollo por dentro y muchas personas pasan después a desarrollo, DevOps o producto. Y lo que aprendes probando te hace mejor programando.

### ¿Vale la pena la certificación ISTQB?

La certificación ISTQB Foundation es la más conocida en QA y algunas empresas la valoran, sobre todo en consultoras. No es obligatoria: un portfolio con pruebas reales suele pesar más. Si la preparas, te sirve para ordenar los conceptos.

### ¿Quién escribe las pruebas, desarrollo o QA?

Los dos. Lo habitual es que quien programa escriba las pruebas unitarias de su código, y que QA se centre en las de integración, las de extremo a extremo, las exploratorias y en decidir qué hay que probar. En los equipos buenos, la calidad es cosa de todo el equipo.',
        'Testing i QA: què és, tipus de proves i com començar',
        'Què és el testing i QA, tipus de proves (unitàries, integració, E2E), el teu primer test automatitzat, com escriure un informe d''error i com començar en QA per a la primera feina tech.',
        'Cada vegada que una aplicació falla en producció, algú es pregunta: «això no es va provar?». El **testing** és la part del desenvolupament que s''encarrega que això passi el menys possible, i **QA** (*Quality Assurance*, assegurament de la qualitat) és el perfil que en té cura a l''equip. Saber provar el teu codi et fa millor en qualsevol lloc tech, i QA és a més una de les portes d''entrada més habituals per aconseguir la primera feina.

## Testing i QA: no són exactament el mateix

- **Testing:** comprovar que el programari fa el que ha de fer. És una activitat: executar proves, trobar errors i comprovar que s''han arreglat.
- **QA:** tenir cura de la qualitat de tot el procés, no només del resultat. Inclou definir què es prova i quan, revisar els requisits abans de programar i ajudar que l''equip cometi menys errors.

En el dia a dia es fan servir gairebé com a sinònims, i a les ofertes veuràs llocs de *QA tester*, *QA analyst* o *QA engineer*.

## Per què es prova el programari

- **Un error és més barat com més aviat es troba.** Arreglar-lo mentre programes costa minuts; arreglar-lo quan ja el fan servir milers de persones costa molt més.
- **Les proves donen confiança per canviar el codi.** Si canvies alguna cosa i les proves continuen passant, saps que no has trencat el que ja funcionava.
- **Les proves documenten.** Un bon test explica com s''ha de comportar el codi millor que molts comentaris.

## Els tipus de proves que més sentiràs

### Segons quina part del sistema proven

- **Unitàries:** proven una peça petita (una funció o un component) de manera aïllada. Són ràpides i se n''escriuen moltes.
- **D''integració:** proven que diverses peces funcionen bé juntes, per exemple el teu backend amb la base de dades o amb una [API](/guias/que-es-una-api).
- **D''extrem a extrem** (*end-to-end* o E2E): proven l''aplicació sencera com la faria servir una persona: obrir el web, omplir un formulari i comprovar el resultat. Són les més realistes, però també les més lentes.

Se sol parlar de la **piràmide de proves**: moltes unitàries a la base, menys d''integració al mig i unes poques d''extrem a extrem a dalt.

### Segons com es fan

- **Manuals:** una persona segueix uns passos i comprova el resultat. Són imprescindibles per explorar i per al que és difícil d''automatitzar.
- **Automatitzades:** un programa executa les proves per tu, cada vegada que canvies el codi.

### Altres que apareixen a les ofertes

- **De regressió:** comprovar que el que ja funcionava continua funcionant després d''un canvi.
- **Exploratòries:** fer servir l''aplicació sense guió, buscant què pot fallar.
- **No funcionals:** rendiment (aguanta moltes visites?), seguretat i accessibilitat (la pot fer servir tothom?).

## El teu primer test automatitzat

Imagina una funció que calcula el preu amb descompte:

```javascript
export function preuAmbDescompte(preu, percentatge) {
  if (percentatge < 0 || percentatge > 100) {
    throw new Error(''Percentatge no vàlid'')
  }
  return preu - (preu * percentatge) / 100
}
```

Així seria la seva prova unitària amb Vitest (amb Jest és gairebé igual):

```javascript
import { describe, expect, it } from ''vitest''
import { preuAmbDescompte } from ''./preus''

describe(''preuAmbDescompte'', () => {
  it(''aplica el descompte'', () => {
    expect(preuAmbDescompte(100, 20)).toBe(80)
  })

  it(''no canvia el preu sense descompte'', () => {
    expect(preuAmbDescompte(50, 0)).toBe(50)
  })

  it(''rebutja un percentatge més gran que 100'', () => {
    expect(() => preuAmbDescompte(100, 150)).toThrow(''Percentatge no vàlid'')
  })
})
```

Fixa''t que no només es prova el cas normal: també els **límits** (0 %) i els **casos d''error** (150 %). Pensar en aquests casos és l''habilitat més important de QA.

Les proves s''executen amb una ordre i et diuen què passa i què falla:

```
$ npx vitest run
 ✓ preus.test.js (3 tests)
 Tests  3 passed (3)
```

## Com escriure un bon informe d''error

Trobar un error és la meitat de la feina; l''altra meitat és explicar-lo perquè es pugui arreglar. Un bon informe (*bug report*) té:

- **Títol clar:** «El botó Pagar no respon amb targetes que caduquen aquest mes».
- **Passos per reproduir-lo**, numerats i concrets.
- **Resultat esperat** i **resultat obtingut**.
- **Entorn:** navegador, sistema operatiu, mòbil o escriptori, versió de l''aplicació.
- **Proves:** captures, vídeo o missatges d''error.

Si una altra persona pot reproduir l''error seguint els teus passos sense preguntar-te res, l''informe és bo.

## Les eines que demanen les ofertes junior

- **Gestió de proves i errors:** Jira, i de vegades TestRail o Xray per organitzar els casos de prova.
- **Proves d''API:** Postman o Bruno, per enviar peticions i comprovar les respostes.
- **Proves d''extrem a extrem:** Playwright, Cypress o Selenium.
- **Proves unitàries:** Vitest o Jest a JavaScript, JUnit a Java, pytest a Python.
- **Git:** per treballar amb el codi i les proves de l''equip. Si et falta base, tens la píndola de [Git i GitHub](/guias/git-y-github-para-principiantes).

## Com començar en QA

1. **Aprèn els conceptes:** tipus de proves, casos de prova, cicle de vida d''un error.
2. **Practica proves manuals** en aplicacions reals: tria un web que facis servir i escriu-ne els casos de prova i els errors que trobis.
3. **Aprèn a provar una API** amb Postman: peticions, codis d''estat i validar respostes.
4. **Automatitza:** comença amb Playwright o Cypress provant el flux principal d''un web, com registrar-se o cercar.
5. **Afegeix-ho al teu portfolio:** un repositori amb les teves proves automatitzades, un README que expliqui què proves i per què, i algun informe d''error d''exemple. T''hi ajuda la píndola sobre [el portfolio que aconsegueix entrevistes](/guias/portfolio-que-consigue-entrevistas).

## Com és l''entrevista de QA

Solen aparèixer:

- **Preguntes de conceptes:** diferència entre prova unitària i d''integració, què és una prova de regressió, què fas quan trobes un error.
- **Un exercici pràctic:** «Com provaries aquest formulari de registre?». Valoren que pensis en casos normals, límits, errors, accessibilitat i seguretat.
- **Automatització:** en llocs de *QA engineer*, escriure o llegir una prova senzilla.

Per preparar la resta del procés, tens la píndola de [la primera entrevista tècnica](/guias/como-preparar-tu-primera-entrevista-tecnica).

## En resum

- **Testing és comprovar que el programari funciona; QA és tenir cura de la qualitat de tot el procés.**
- **Piràmide de proves:** moltes unitàries, algunes d''integració i poques d''extrem a extrem.
- **Prova els límits i els errors**, no només el cas normal.
- **Un bon informe d''error** permet reproduir-lo sense preguntar res.
- **Per començar:** proves manuals, API amb Postman, automatització amb Playwright o Cypress i un projecte al teu portfolio.

## Preguntes freqüents

### Cal saber programar per treballar en QA?

Per començar en QA manual, no sempre, però ajuda molt. Per a QA automatitzat, sí: necessitaràs un llenguatge (JavaScript, Python o Java) per escriure les proves. Cada vegada més ofertes demanen una mica d''automatització, així que aprendre a programar t''obre moltes més portes.

### QA és una bona porta d''entrada al sector tech?

Sí. Hi ha ofertes junior, s''aprèn com funciona un equip de desenvolupament per dins i moltes persones passen després a desenvolupament, DevOps o producte. I el que aprens provant et fa millor programant.

### Val la pena la certificació ISTQB?

La certificació ISTQB Foundation és la més coneguda en QA i algunes empreses la valoren, sobretot a les consultores. No és obligatòria: un portfolio amb proves reals sol pesar més. Si la prepares, et serveix per ordenar els conceptes.

### Qui escriu les proves, desenvolupament o QA?

Tots dos. El més habitual és que qui programa escrigui les proves unitàries del seu codi, i que QA se centri en les d''integració, les d''extrem a extrem, les exploratòries i en decidir què cal provar. En els bons equips, la qualitat és cosa de tot l''equip.',
        'Testing and QA: what it is, types of tests and how to get started',
        'What testing and QA are, types of tests (unit, integration, E2E), your first automated test, how to write a bug report and how to get started in QA for your first tech job.',
        'Every time an application breaks in production, someone asks: "wasn''t this tested?". **Testing** is the part of development that makes that happen as rarely as possible, and **QA** (*Quality Assurance*) is the role that looks after it in the team. Knowing how to test your code makes you better in any tech role, and QA is also one of the most common ways to land your first job.

## Testing and QA: not quite the same thing

- **Testing:** checking that the software does what it should. It is an activity: running tests, finding bugs and checking they have been fixed.
- **QA:** looking after the quality of the whole process, not just the result. It includes deciding what gets tested and when, reviewing requirements before coding starts and helping the team make fewer mistakes.

Day to day the two are used almost as synonyms, and in job offers you will see roles such as *QA tester*, *QA analyst* or *QA engineer*.

## Why software is tested

- **A bug is cheaper the earlier you find it.** Fixing it while you code takes minutes; fixing it once thousands of people are using it costs much more.
- **Tests give you confidence to change code.** If you change something and the tests still pass, you know you haven''t broken what already worked.
- **Tests document.** A good test explains how the code should behave better than many comments.

## The types of tests you will hear about most

### By which part of the system they test

- **Unit tests:** test a small piece (a function or a component) in isolation. They are fast and you write lots of them.
- **Integration tests:** test that several pieces work well together, for example your backend with the database or with an [API](/guias/que-es-una-api).
- **End-to-end tests** (E2E): test the whole application the way a person would use it: open the website, fill in a form and check the result. They are the most realistic, but also the slowest.

People often talk about the **testing pyramid**: many unit tests at the base, fewer integration tests in the middle and a few end-to-end tests at the top.

### By how they are done

- **Manual:** a person follows some steps and checks the result. Essential for exploring and for what is hard to automate.
- **Automated:** a program runs the tests for you, every time the code changes.

### Others that appear in job offers

- **Regression tests:** checking that what already worked still works after a change.
- **Exploratory tests:** using the application without a script, looking for what might break.
- **Non-functional tests:** performance (can it handle lots of visits?), security and accessibility (can everyone use it?).

## Your first automated test

Imagine a function that calculates a discounted price:

```javascript
export function discountedPrice(price, percentage) {
  if (percentage < 0 || percentage > 100) {
    throw new Error(''Invalid percentage'')
  }
  return price - (price * percentage) / 100
}
```

This is what its unit test looks like with Vitest (with Jest it is almost the same):

```javascript
import { describe, expect, it } from ''vitest''
import { discountedPrice } from ''./prices''

describe(''discountedPrice'', () => {
  it(''applies the discount'', () => {
    expect(discountedPrice(100, 20)).toBe(80)
  })

  it(''keeps the price without a discount'', () => {
    expect(discountedPrice(50, 0)).toBe(50)
  })

  it(''rejects a percentage above 100'', () => {
    expect(() => discountedPrice(100, 150)).toThrow(''Invalid percentage'')
  })
})
```

Notice that it doesn''t just test the normal case: it also tests the **edges** (0%) and the **error cases** (150%). Thinking about those cases is the most important QA skill.

Tests run with one command and tell you what passes and what fails:

```
$ npx vitest run
 ✓ prices.test.js (3 tests)
 Tests  3 passed (3)
```

## How to write a good bug report

Finding a bug is half the job; the other half is describing it so it can be fixed. A good bug report has:

- **A clear title:** "The Pay button doesn''t respond with cards that expire this month".
- **Steps to reproduce it**, numbered and specific.
- **Expected result** and **actual result**.
- **Environment:** browser, operating system, mobile or desktop, app version.
- **Evidence:** screenshots, a video or error messages.

If someone else can reproduce the bug by following your steps without asking you anything, the report is good.

## The tools junior job offers ask for

- **Test and bug management:** Jira, and sometimes TestRail or Xray to organise test cases.
- **API testing:** Postman or Bruno, to send requests and check the responses.
- **End-to-end testing:** Playwright, Cypress or Selenium.
- **Unit testing:** Vitest or Jest in JavaScript, JUnit in Java, pytest in Python.
- **Git:** to work with the team''s code and tests. If you need the basics, see the guide on [Git and GitHub](/guias/git-y-github-para-principiantes).

## How to get started in QA

1. **Learn the concepts:** types of tests, test cases, the life cycle of a bug.
2. **Practise manual testing** on real applications: pick a website you use and write its test cases and the bugs you find.
3. **Learn to test an API** with Postman: requests, status codes and validating responses.
4. **Automate:** start with Playwright or Cypress testing a website''s main flow, such as signing up or searching.
5. **Add it to your portfolio:** a repository with your automated tests, a README explaining what you test and why, and a sample bug report. The guide on [the portfolio that gets interviews](/guias/portfolio-que-consigue-entrevistas) will help.

## What the QA interview looks like

You will usually get:

- **Concept questions:** the difference between unit and integration tests, what a regression test is, what you do when you find a bug.
- **A practical exercise:** "How would you test this sign-up form?". They value you thinking about normal cases, edges, errors, accessibility and security.
- **Automation:** for *QA engineer* roles, writing or reading a simple test.

To prepare for the rest of the process, see the guide on [your first technical interview](/guias/como-preparar-tu-primera-entrevista-tecnica).

## In short

- **Testing checks that the software works; QA looks after the quality of the whole process.**
- **Testing pyramid:** many unit tests, some integration tests and a few end-to-end tests.
- **Test the edges and the errors**, not just the normal case.
- **A good bug report** lets anyone reproduce it without asking.
- **To start:** manual testing, APIs with Postman, automation with Playwright or Cypress and a project in your portfolio.

## Frequently asked questions

### Do I need to know how to code to work in QA?

To start in manual QA, not always, but it helps a lot. For automated QA, yes: you will need a language (JavaScript, Python or Java) to write the tests. More and more offers ask for some automation, so learning to code opens many more doors.

### Is QA a good way into tech?

Yes. There are junior openings, you learn how a development team works from the inside, and many people later move into development, DevOps or product. And what you learn by testing makes you a better programmer.

### Is the ISTQB certification worth it?

The ISTQB Foundation certification is the best known in QA and some companies value it, especially consultancies. It is not required: a portfolio with real tests usually counts for more. If you prepare for it, it helps you organise the concepts.

### Who writes the tests, developers or QA?

Both. Usually whoever writes the code also writes its unit tests, and QA focuses on integration, end-to-end and exploratory tests and on deciding what needs testing. In good teams, quality is everyone''s job.',
        'testing, QA, qa testing, pruebas de código, pruebas unitarias, pruebas end-to-end, QA junior, tester, informe de error, Playwright, Cypress, primer empleo tech',
        'testing, QA, proves de codi, proves unitàries, proves end-to-end, QA júnior, tester, informe d''error, Playwright, Cypress, primera feina tech',
        'testing, QA, qa testing, code testing, unit tests, end-to-end tests, junior QA, tester, bug report, Playwright, Cypress, first tech job',
        true, current_timestamp, current_timestamp, current_timestamp);
