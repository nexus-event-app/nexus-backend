insert into guides (slug, category, title, description, content, title_ca, description_ca, content_ca,
                    title_en, description_en, content_en, keywords, keywords_ca, keywords_en,
                    published, published_at, created_at, updated_at)
values ('que-es-una-api',
        'HERRAMIENTAS',
        'Qué es una API: guía fácil para principiantes, con REST, JSON y tu primera petición',
        'Qué es una API explicado con ejemplos sencillos: cómo funciona, qué son REST y JSON, los métodos GET y POST, los códigos de respuesta y cómo usar tu primera API en un proyecto.',
        'Si estás aprendiendo a programar, habrás oído la palabra **API** en todas partes: en las ofertas de empleo, en los tutoriales y en las entrevistas técnicas. Es uno de esos términos que todo el mundo da por sabido, pero que al principio cuesta entender.

En esta píldora te lo explicamos sin rodeos, con ejemplos sencillos, y al final harás tu primera petición a una API real.

## 1. Qué es una API

API son las siglas en inglés de *Application Programming Interface*, es decir, **interfaz de programación de aplicaciones**. Dicho de forma sencilla: es **un conjunto de reglas que permite que dos programas se comuniquen entre sí**.

Piensa en un restaurante. Tú (el programa que pide algo) no entras en la cocina (el servidor con los datos): le dices al **camarero** lo que quieres, él lo lleva a la cocina y te trae el plato. La API es ese camarero: sabe qué puedes pedir, cómo pedirlo y te trae la respuesta.

## 2. Dónde usas APIs sin darte cuenta

- Cuando una web te deja **entrar con Google**, está usando la API de Google.
- Cuando una app del tiempo te enseña la previsión, pide los datos a una **API meteorológica**.
- Cuando ves un mapa dentro de una web, viene de la **API de un servicio de mapas**.
- En Primer Commit, la parte visual de la web pide los eventos, las ofertas y el foro a **nuestra propia API**.

## 3. Cómo funciona una petición

Casi todas las APIs web funcionan sobre **HTTP**, el mismo protocolo que usa tu navegador para cargar páginas. El intercambio siempre tiene dos partes:

1. **La petición (request):** tu programa pide algo a una dirección concreta de la API, llamada **endpoint**. Por ejemplo: `https://api.ejemplo.com/eventos`.
2. **La respuesta (response):** la API devuelve los datos que has pedido y un **código de estado** que dice si todo ha ido bien.

## 4. Los métodos HTTP: qué quieres hacer

Cada petición lleva un **método** que indica qué quieres hacer con los datos:

- **GET:** leer o pedir datos. Por ejemplo, ver la lista de eventos.
- **POST:** crear algo nuevo. Por ejemplo, publicar un comentario.
- **PUT:** sustituir algo que ya existe por una versión nueva.
- **PATCH:** cambiar solo una parte de algo.
- **DELETE:** borrar algo.

Un truco para recordarlo: es lo que en programación se llama **CRUD** (crear, leer, actualizar y borrar).

## 5. Qué es REST

**REST** es la forma más habitual de diseñar APIs web. La describió Roy Fielding en su tesis doctoral en la Universidad de California en Irvine, en el año 2000. Una API REST se organiza en **recursos** (eventos, usuarios, ofertas…), cada uno con su dirección, y usa los métodos HTTP para trabajar con ellos:

- `GET /eventos` → lista de eventos.
- `GET /eventos/7` → el evento número 7.
- `POST /eventos` → crear un evento.
- `DELETE /eventos/7` → borrar el evento número 7.

Cuando una oferta pide «consumir APIs REST», se refiere a esto.

## 6. Qué es JSON

La mayoría de las APIs devuelven los datos en **JSON**, un formato de texto muy fácil de leer, con llaves y pares de **clave y valor**. Por ejemplo, un evento podría verse así:

`{ "titulo": "Meetup de JavaScript", "ciudad": "Barcelona", "gratis": true }`

Si sabes leer un objeto de JavaScript, sabes leer JSON.

## 7. Los códigos de respuesta

Cada respuesta trae un número que te dice qué ha pasado. Los más comunes:

- **200 OK:** todo ha ido bien.
- **201 Created:** se ha creado lo que pedías (después de un POST).
- **400 Bad Request:** la petición está mal formada.
- **401 Unauthorized:** necesitas identificarte.
- **403 Forbidden:** te has identificado, pero no tienes permiso.
- **404 Not Found:** lo que buscas no existe.
- **500 Internal Server Error:** algo ha fallado en el servidor.

Una regla fácil: los que empiezan por **2** son éxito, por **4** son un fallo de la petición y por **5** son un fallo del servidor.

## 8. Tu primera petición, paso a paso

Vamos a pedir el tiempo actual de Barcelona a **Open-Meteo**, una API gratuita que no necesita registro para uso personal.

1. **Desde el navegador:** pega esta dirección en la barra y pulsa Intro:
   `https://api.open-meteo.com/v1/forecast?latitude=41.39&longitude=2.17&current=temperature_2m`
   Verás un JSON con la temperatura. Acabas de hacer un GET.
2. **Desde JavaScript:** abre la consola del navegador (F12) y escribe:
   `fetch("https://api.open-meteo.com/v1/forecast?latitude=41.39&longitude=2.17&current=temperature_2m").then((respuesta) => respuesta.json()).then((datos) => console.log(datos.current))`
3. **Con una herramienta:** prueba **Postman** o la extensión **Thunder Client** de VS Code. Te dejan hacer peticiones con cualquier método y ver la respuesta ordenada.

## 9. APIs gratuitas para practicar

- **JSONPlaceholder:** una API de prueba con datos falsos, perfecta para practicar GET, POST, PUT y DELETE sin miedo a romper nada.
- **PokéAPI:** datos de Pokémon, muy bien documentada y divertida para un primer proyecto.
- **Open-Meteo:** previsión del tiempo de cualquier lugar.

Antes de usar una API en un proyecto, lee su documentación y sus límites de uso: cada una tiene sus propias normas.

## 10. Cómo sacarle partido en tu portfolio

- **Haz un proyecto que consuma una API:** una app del tiempo, una pokédex o un buscador. Es de los proyectos que más se ven en los portfolios junior porque demuestra que sabes trabajar con datos reales.
- **Gestiona los errores:** enseña un mensaje claro si la API no responde o devuelve un 404. Es un detalle que se nota en las entrevistas técnicas.
- **Nunca subas tus claves a GitHub:** si una API te da una clave, guárdala fuera del código, en un archivo `.env` que no se suba al repositorio.
- **Cuéntalo en el README:** qué API usas y para qué.

Y si quieres repasar estos términos jugando, prueba el [rosco del commit](/rosco-del-commit): la A empieza por API. Si te atascas, pregunta en el [foro](/foro).

## Preguntas frecuentes

### ¿Qué es una API en palabras sencillas?

Es un conjunto de reglas que permite que dos programas se comuniquen. Funciona como un camarero: tu programa le pide algo, la API lo busca en el servidor y te devuelve la respuesta, normalmente en formato JSON.

### ¿Qué diferencia hay entre una API y una API REST?

API es el concepto general: cualquier forma de que dos programas se comuniquen. Una API REST es un tipo concreto de API web que organiza los datos en recursos con su propia dirección y usa los métodos HTTP, como GET, POST, PUT y DELETE, para trabajar con ellos.

### ¿Necesito saber backend para usar una API?

No. Para consumir una API desde el frontend te basta con JavaScript y la función `fetch`. Crear tu propia API ya es trabajo de backend, con herramientas como Node.js, Spring Boot o Django.

### ¿Las APIs son gratis?

Muchas tienen un plan gratuito, a veces con registro y una clave de acceso, y con un límite de peticiones. Para practicar hay APIs públicas sin clave, como JSONPlaceholder, PokéAPI u Open-Meteo para uso personal. Revisa siempre las condiciones de cada una.',
        'Què és una API: guia fàcil per a principiants, amb REST, JSON i la teva primera petició',
        'Què és una API explicat amb exemples senzills: com funciona, què són REST i JSON, els mètodes GET i POST, els codis de resposta i com fer servir la teva primera API en un projecte.',
        'Si estàs aprenent a programar, hauràs sentit la paraula **API** a tot arreu: a les ofertes de feina, als tutorials i a les entrevistes tècniques. És un d’aquells termes que tothom dona per sabut, però que al principi costa d’entendre.

En aquesta píndola t’ho expliquem sense embuts, amb exemples senzills, i al final faràs la teva primera petició a una API real.

## 1. Què és una API

API són les sigles en anglès d’*Application Programming Interface*, és a dir, **interfície de programació d’aplicacions**. Dit de manera senzilla: és **un conjunt de regles que permet que dos programes es comuniquin entre si**.

Pensa en un restaurant. Tu (el programa que demana alguna cosa) no entres a la cuina (el servidor amb les dades): li dius al **cambrer** què vols, ell ho porta a la cuina i et porta el plat. L’API és aquest cambrer: sap què pots demanar, com demanar-ho i et porta la resposta.

## 2. On fas servir APIs sense adonar-te’n

- Quan un web et deixa **entrar amb Google**, fa servir l’API de Google.
- Quan una app del temps t’ensenya la previsió, demana les dades a una **API meteorològica**.
- Quan veus un mapa dins d’un web, ve de l’**API d’un servei de mapes**.
- A Primer Commit, la part visual del web demana els esdeveniments, les ofertes i el fòrum a **la nostra pròpia API**.

## 3. Com funciona una petició

Gairebé totes les APIs web funcionen sobre **HTTP**, el mateix protocol que fa servir el teu navegador per carregar pàgines. L’intercanvi sempre té dues parts:

1. **La petició (request):** el teu programa demana alguna cosa a una adreça concreta de l’API, anomenada **endpoint**. Per exemple: `https://api.exemple.com/esdeveniments`.
2. **La resposta (response):** l’API retorna les dades que has demanat i un **codi d’estat** que diu si tot ha anat bé.

## 4. Els mètodes HTTP: què vols fer

Cada petició porta un **mètode** que indica què vols fer amb les dades:

- **GET:** llegir o demanar dades. Per exemple, veure la llista d’esdeveniments.
- **POST:** crear una cosa nova. Per exemple, publicar un comentari.
- **PUT:** substituir una cosa que ja existeix per una versió nova.
- **PATCH:** canviar només una part d’una cosa.
- **DELETE:** esborrar una cosa.

Un truc per recordar-ho: és el que en programació s’anomena **CRUD** (crear, llegir, actualitzar i esborrar).

## 5. Què és REST

**REST** és la manera més habitual de dissenyar APIs web. La va descriure Roy Fielding a la seva tesi doctoral a la Universitat de Califòrnia a Irvine, l’any 2000. Una API REST s’organitza en **recursos** (esdeveniments, usuaris, ofertes…), cadascun amb la seva adreça, i fa servir els mètodes HTTP per treballar-hi:

- `GET /esdeveniments` → llista d’esdeveniments.
- `GET /esdeveniments/7` → l’esdeveniment número 7.
- `POST /esdeveniments` → crear un esdeveniment.
- `DELETE /esdeveniments/7` → esborrar l’esdeveniment número 7.

Quan una oferta demana «consumir APIs REST», es refereix a això.

## 6. Què és JSON

La majoria de les APIs retornen les dades en **JSON**, un format de text molt fàcil de llegir, amb claus i parells de **clau i valor**. Per exemple, un esdeveniment es podria veure així:

`{ "titol": "Meetup de JavaScript", "ciutat": "Barcelona", "gratuit": true }`

Si saps llegir un objecte de JavaScript, saps llegir JSON.

## 7. Els codis de resposta

Cada resposta porta un número que et diu què ha passat. Els més comuns:

- **200 OK:** tot ha anat bé.
- **201 Created:** s’ha creat el que demanaves (després d’un POST).
- **400 Bad Request:** la petició està mal formada.
- **401 Unauthorized:** t’has d’identificar.
- **403 Forbidden:** t’has identificat, però no tens permís.
- **404 Not Found:** el que busques no existeix.
- **500 Internal Server Error:** alguna cosa ha fallat al servidor.

Una regla fàcil: els que comencen per **2** són èxit, per **4** són un error de la petició i per **5** són un error del servidor.

## 8. La teva primera petició, pas a pas

Demanarem el temps actual de Barcelona a **Open-Meteo**, una API gratuïta que no necessita registre per a ús personal.

1. **Des del navegador:** enganxa aquesta adreça a la barra i prem Retorn:
   `https://api.open-meteo.com/v1/forecast?latitude=41.39&longitude=2.17&current=temperature_2m`
   Veuràs un JSON amb la temperatura. Acabes de fer un GET.
2. **Des de JavaScript:** obre la consola del navegador (F12) i escriu:
   `fetch("https://api.open-meteo.com/v1/forecast?latitude=41.39&longitude=2.17&current=temperature_2m").then((resposta) => resposta.json()).then((dades) => console.log(dades.current))`
3. **Amb una eina:** prova **Postman** o l’extensió **Thunder Client** de VS Code. Et deixen fer peticions amb qualsevol mètode i veure la resposta ordenada.

## 9. APIs gratuïtes per practicar

- **JSONPlaceholder:** una API de prova amb dades falses, perfecta per practicar GET, POST, PUT i DELETE sense por de trencar res.
- **PokéAPI:** dades de Pokémon, molt ben documentada i divertida per a un primer projecte.
- **Open-Meteo:** previsió del temps de qualsevol lloc.

Abans de fer servir una API en un projecte, llegeix-ne la documentació i els límits d’ús: cadascuna té les seves normes.

## 10. Com treure’n profit al teu portfolio

- **Fes un projecte que consumeixi una API:** una app del temps, una pokèdex o un cercador. És dels projectes que més es veuen als portfolios júnior perquè demostra que saps treballar amb dades reals.
- **Gestiona els errors:** mostra un missatge clar si l’API no respon o retorna un 404. És un detall que es nota a les entrevistes tècniques.
- **No pugis mai les teves claus a GitHub:** si una API et dona una clau, desa-la fora del codi, en un fitxer `.env` que no es pugi al repositori.
- **Explica-ho al README:** quina API fas servir i per a què.

I si vols repassar aquests termes jugant, prova el [rosco del commit](/rosco-del-commit): l’A comença per API. Si t’encalles, pregunta al [fòrum](/foro).

## Preguntes freqüents

### Què és una API en paraules senzilles?

És un conjunt de regles que permet que dos programes es comuniquin. Funciona com un cambrer: el teu programa li demana alguna cosa, l’API la busca al servidor i et retorna la resposta, normalment en format JSON.

### Quina diferència hi ha entre una API i una API REST?

API és el concepte general: qualsevol manera que dos programes es comuniquin. Una API REST és un tipus concret d’API web que organitza les dades en recursos amb la seva pròpia adreça i fa servir els mètodes HTTP, com GET, POST, PUT i DELETE, per treballar-hi.

### He de saber backend per fer servir una API?

No. Per consumir una API des del frontend n’hi ha prou amb JavaScript i la funció `fetch`. Crear la teva pròpia API ja és feina de backend, amb eines com Node.js, Spring Boot o Django.

### Les APIs són gratuïtes?

Moltes tenen un pla gratuït, de vegades amb registre i una clau d’accés, i amb un límit de peticions. Per practicar hi ha APIs públiques sense clau, com JSONPlaceholder, PokéAPI o Open-Meteo per a ús personal. Revisa sempre les condicions de cadascuna.',
        'What an API is: an easy guide for beginners, with REST, JSON and your first request',
        'What an API is, explained with simple examples: how it works, what REST and JSON are, the GET and POST methods, response codes and how to use your first API in a project.',
        'If you are learning to code, you will have heard the word **API** everywhere: in job ads, in tutorials and in technical interviews. It is one of those terms everyone takes for granted, but it can be hard to grasp at first.

In this tech bite we explain it plainly, with simple examples, and at the end you will make your first request to a real API.

## 1. What an API is

API stands for *Application Programming Interface*. Put simply, it is **a set of rules that lets two programs talk to each other**.

Think of a restaurant. You (the program asking for something) don’t walk into the kitchen (the server with the data): you tell the **waiter** what you want, they take it to the kitchen and bring you the dish. The API is that waiter: it knows what you can order, how to order it and brings you the answer.

## 2. Where you use APIs without noticing

- When a website lets you **sign in with Google**, it is using Google’s API.
- When a weather app shows you the forecast, it asks a **weather API** for the data.
- When you see a map inside a website, it comes from a **map service’s API**.
- At Primer Commit, the visual part of the website asks **our own API** for events, jobs and forum posts.

## 3. How a request works

Almost every web API works over **HTTP**, the same protocol your browser uses to load pages. The exchange always has two parts:

1. **The request:** your program asks for something at a specific API address, called an **endpoint**. For example: `https://api.example.com/events`.
2. **The response:** the API returns the data you asked for and a **status code** that tells you whether everything went well.

## 4. HTTP methods: what you want to do

Each request carries a **method** that says what you want to do with the data:

- **GET:** read or fetch data. For example, see the list of events.
- **POST:** create something new. For example, post a comment.
- **PUT:** replace something that already exists with a new version.
- **PATCH:** change just part of something.
- **DELETE:** delete something.

A tip to remember it: this is what programmers call **CRUD** (create, read, update and delete).

## 5. What REST is

**REST** is the most common way to design web APIs. Roy Fielding described it in his doctoral thesis at the University of California, Irvine, in 2000. A REST API is organised into **resources** (events, users, jobs…), each with its own address, and uses HTTP methods to work with them:

- `GET /events` → list of events.
- `GET /events/7` → event number 7.
- `POST /events` → create an event.
- `DELETE /events/7` → delete event number 7.

When a job ad asks for “consuming REST APIs”, this is what it means.

## 6. What JSON is

Most APIs return data in **JSON**, a very readable text format with braces and **key-value** pairs. For example, an event could look like this:

`{ "title": "JavaScript Meetup", "city": "Barcelona", "free": true }`

If you can read a JavaScript object, you can read JSON.

## 7. Response codes

Every response comes with a number that tells you what happened. The most common ones:

- **200 OK:** everything went well.
- **201 Created:** what you asked for has been created (after a POST).
- **400 Bad Request:** the request is malformed.
- **401 Unauthorized:** you need to identify yourself.
- **403 Forbidden:** you are identified, but you don’t have permission.
- **404 Not Found:** what you are looking for doesn’t exist.
- **500 Internal Server Error:** something went wrong on the server.

An easy rule: codes starting with **2** mean success, with **4** a problem with the request and with **5** a problem on the server.

## 8. Your first request, step by step

Let’s ask **Open-Meteo**, a free API that needs no sign-up for personal use, for the current weather in Barcelona.

1. **From your browser:** paste this address into the address bar and press Enter:
   `https://api.open-meteo.com/v1/forecast?latitude=41.39&longitude=2.17&current=temperature_2m`
   You will see JSON with the temperature. You have just made a GET request.
2. **From JavaScript:** open the browser console (F12) and type:
   `fetch("https://api.open-meteo.com/v1/forecast?latitude=41.39&longitude=2.17&current=temperature_2m").then((response) => response.json()).then((data) => console.log(data.current))`
3. **With a tool:** try **Postman** or the **Thunder Client** extension for VS Code. They let you make requests with any method and see the response neatly.

## 9. Free APIs to practise with

- **JSONPlaceholder:** a test API with fake data, perfect for practising GET, POST, PUT and DELETE without fear of breaking anything.
- **PokéAPI:** Pokémon data, very well documented and fun for a first project.
- **Open-Meteo:** weather forecasts for anywhere.

Before using an API in a project, read its documentation and usage limits: each one has its own rules.

## 10. How to make it count in your portfolio

- **Build a project that uses an API:** a weather app, a Pokédex or a search tool. It is one of the most common projects in junior portfolios because it shows you can work with real data.
- **Handle errors:** show a clear message if the API doesn’t respond or returns a 404. It is a detail that stands out in technical interviews.
- **Never push your keys to GitHub:** if an API gives you a key, keep it out of your code, in a `.env` file that is not uploaded to the repository.
- **Explain it in the README:** which API you use and what for.

And if you want to review these terms by playing, try the [Commit Wheel](/rosco-del-commit): A is for API. If you get stuck, ask in the [forum](/foro).

## Frequently asked questions

### What is an API in simple words?

It is a set of rules that lets two programs communicate. It works like a waiter: your program asks for something, the API fetches it from the server and returns the answer, usually in JSON format.

### What is the difference between an API and a REST API?

API is the general concept: any way for two programs to communicate. A REST API is a specific kind of web API that organises data into resources with their own address and uses HTTP methods, such as GET, POST, PUT and DELETE, to work with them.

### Do I need to know backend to use an API?

No. To consume an API from the frontend, JavaScript and the `fetch` function are enough. Building your own API is backend work, with tools such as Node.js, Spring Boot or Django.

### Are APIs free?

Many have a free plan, sometimes with sign-up and an access key, and with a request limit. For practice there are public APIs with no key, such as JSONPlaceholder, PokéAPI or Open-Meteo for personal use. Always check each one’s terms.',
        'API, REST, JSON, HTTP, GET, POST, Endpoint, fetch, Postman, Portfolio',
        'API, REST, JSON, HTTP, GET, POST, Endpoint, fetch, Postman, Portfolio',
        'API, REST, JSON, HTTP, GET, POST, Endpoint, fetch, Postman, Portfolio',
        true, current_timestamp, current_timestamp, current_timestamp);
