insert into guides (slug, category, title, description, content, title_ca, description_ca, content_ca,
                    title_en, description_en, content_en, keywords, keywords_ca, keywords_en,
                    published, published_at, created_at, updated_at)
values ('deploy-para-principiantes',
        'HERRAMIENTAS',
        'Deploy para principiantes: cómo publicar tu proyecto en internet',
        'Qué es desplegar, dónde publicar tu frontend o tu backend, variables de entorno, errores típicos y un caso práctico de servidor, explicado para perfiles junior y tu portfolio.',
        'Tu proyecto funciona en `localhost`, pero solo lo ves tú. Para que lo abra quien revisa tu candidatura, tu familia o el resto de tu bootcamp, tienes que **desplegarlo** (*deploy*): ponerlo en un ordenador conectado a internet, con una dirección que cualquiera pueda visitar.

Subir el código a GitHub no es desplegar: GitHub guarda el código, pero no lo ejecuta. Desplegar es que tu aplicación **esté funcionando** en algún sitio. Y en un portfolio se nota mucho: como contamos en la píldora del [portfolio que consigue entrevistas](/guias/portfolio-que-consigue-entrevistas), una demo que se puede abrir vale más que cualquier captura.

## Qué pasa al desplegar

Sea cual sea el servicio, el proceso es parecido:

1. **Se descarga tu código**, normalmente desde tu repositorio de GitHub.
2. **Se construye** (*build*): se instalan las dependencias y se genera la versión final, por ejemplo con `npm run build`.
3. **Se pone en marcha** en un servidor, con su configuración.
4. **Se le asigna una dirección**, con HTTPS para que la conexión vaya cifrada.

Muchos servicios repiten estos pasos solos cada vez que subes cambios a `main`. Eso se llama **despliegue continuo**.

## Tres caminos según tu proyecto

### 1. Una web estática o un frontend

Si tu proyecto es HTML, CSS y JavaScript, o un frontend en React, Vue o Angular que no necesita servidor propio, es lo más fácil. Servicios como **GitHub Pages**, **Netlify** o **Vercel** se conectan a tu repositorio, ejecutan el build y te dan una dirección en minutos.

Es el mejor sitio para empezar: casi siempre tienen una opción gratuita para proyectos personales.

### 2. Un frontend con backend y base de datos

Si tienes una API en Node, Java o Python y una base de datos, necesitas algo que mantenga el backend encendido. Hay plataformas que lo hacen por ti: les indicas el repositorio, cómo arrancar la aplicación y qué base de datos usar, y ellas se encargan del servidor.

Las condiciones de sus planes gratuitos cambian a menudo (algunos «duermen» la aplicación si nadie la usa, otros limitan las horas). Revísalas antes de elegir y no te agobies: para un portfolio, que funcione es suficiente.

### 3. Tu propio servidor

Puedes alquilar un servidor virtual (VPS) y montarlo todo tú: el sistema, Docker, la base de datos, el HTTPS y las copias de seguridad. Es más trabajo y más responsabilidad, pero aprendes muchísimo de cómo funciona una aplicación de verdad. Te vendrá bien manejarte con la [terminal de Linux](/guias/terminal-linux-para-principiantes) y con [Docker](/guias/docker-para-principiantes).

## Lo que nadie te cuenta al principio

### Las variables de entorno y los secretos

Las contraseñas de la base de datos, las claves de APIs o el correo de envío **nunca van en el código**. Van en **variables de entorno**, que configuras en el servicio donde despliegas. En tu ordenador suelen ir en un archivo `.env`, que se añade a `.gitignore` para que no llegue nunca a GitHub.

```
$ cat .gitignore
node_modules
dist
.env
```

Si alguna vez subes una clave por error, no basta con borrarla en el siguiente commit: sigue en el historial. Cámbiala (genera una nueva) cuanto antes.

### Lo que funciona en local puede fallar al desplegar

Los errores más típicos de la primera vez:

- **Direcciones escritas a mano:** si tu frontend llama a `http://localhost:8080`, en internet no funcionará. La dirección de la API debe venir de una variable de entorno.
- **CORS:** el backend tiene que permitir las peticiones desde la dirección real del frontend.
- **Mayúsculas y minúsculas:** en tu ordenador `Logo.png` y `logo.png` pueden ser lo mismo; en un servidor Linux, no.
- **Versiones distintas:** si en local usas una versión de Node o de Java y el servidor otra, el build puede fallar. Indica la versión en tu proyecto.

Cuando algo falle, lo primero es mirar los **registros** (*logs*) del servicio: casi siempre dicen exactamente qué ha pasado.

### La base de datos y las copias

Los datos de tu aplicación desplegada no están en tu ordenador. Si borras la base de datos del servidor, se pierden. Si guardas datos de otras personas, haz copias de seguridad desde el primer día.

## Un caso práctico: el disco que se llenaba solo

Imagina una pequeña web de comunidad: un frontend en React, un backend en Java, una base de datos PostgreSQL, todo con Docker en un servidor de 2 GB de memoria. Para actualizarla hay un script que descarga los cambios, construye las imágenes de Docker y reinicia la aplicación. Todo va bien durante semanas.

Un día, revisando el servidor, el disco está al 62 % y subiendo. La web ocupa poco: las imágenes, unos 1,2 GB; la base de datos, menos de 100 MB. Entonces, ¿qué llena el disco?

```
$ docker system df
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          4         4         1.247GB   0B (0%)
Build Cache     385       0         14.83GB   14.09GB
```

La respuesta: **casi 15 GB de caché de compilación**. Cada vez que Docker construye una imagen, guarda los pasos intermedios para ir más rápido la siguiente vez, pero nunca los borra. Con cada actualización, el montón crece.

La solución fue una línea para borrar la caché de más de tres días, añadida al final del script de actualizar para que se haga sola:

```
$ docker builder prune -f --filter until=72h
```

Liberó 8 GB al momento. Desde entonces se revisa el servidor una vez por semana con `df -h` (disco) y `free -h` (memoria).

La lección: **desplegar no termina cuando la web funciona**. Hay que vigilar el espacio, la memoria, los registros y las copias. Y lo que suele llenar un servidor pequeño no es tu aplicación, sino lo que se acumula a su alrededor.

## Cómo contarlo en una entrevista

Tener tu proyecto desplegado ya suma, pero lo que de verdad destaca es saber explicarlo:

- **Dónde está y por qué** elegiste ese servicio.
- **Cómo se actualiza:** si se despliega solo al subir a `main` o lo haces tú.
- **Cómo guardas los secretos:** variables de entorno, nunca en el código.
- **Un problema que resolviste**, como el del disco. Las historias de errores resueltos dicen mucho de cómo trabajas.

## En resumen

- **Desplegar** es tener tu aplicación funcionando en internet, no solo el código en GitHub.
- **Frontend sin backend:** GitHub Pages, Netlify o Vercel, en minutos.
- **Con backend y base de datos:** una plataforma que lo gestione o tu propio servidor.
- **Los secretos, en variables de entorno**, y el `.env` en `.gitignore`.
- **Si algo falla, mira los registros.**
- **Después de desplegar, vigila:** espacio, memoria y copias de seguridad.

## Preguntas frecuentes

### ¿Tengo que pagar para desplegar mi proyecto?

Para empezar, no: muchos servicios tienen opción gratuita para proyectos personales, sobre todo para frontends. Para un backend con base de datos las condiciones gratuitas son más limitadas y cambian a menudo, así que revísalas antes de elegir.

### ¿Necesito un dominio propio?

No. Los servicios te dan una dirección gratuita, suficiente para un portfolio. Un dominio propio queda más profesional y cuesta poco al año, pero no es imprescindible.

### ¿Qué es el despliegue continuo?

Que tu aplicación se despliega sola cada vez que subes cambios a una rama, normalmente `main`. Muchos servicios lo hacen al conectar tu repositorio. Combinado con pruebas automáticas, evita publicar cambios que rompen algo.

### ¿Y si rompo la web al desplegar?

Pasa en todos los equipos. Por eso conviene desplegar cambios pequeños, probar antes en local y saber cómo volver a la versión anterior: muchos servicios lo hacen con un botón, y con Git siempre puedes deshacer el último cambio y volver a desplegar.',
        'Deploy per a principiants: com publicar el teu projecte a internet',
        'Què és desplegar, on publicar el teu frontend o el teu backend, variables d''entorn, errors típics i un cas pràctic de servidor, explicat per a perfils júnior i el teu portfolio.',
        'El teu projecte funciona a `localhost`, però només el veus tu. Perquè l''obri qui revisa la teva candidatura, la teva família o la resta del teu bootcamp, l''has de **desplegar** (*deploy*): posar-lo en un ordinador connectat a internet, amb una adreça que tothom pugui visitar.

Pujar el codi a GitHub no és desplegar: GitHub desa el codi, però no l''executa. Desplegar és que la teva aplicació **estigui funcionant** en algun lloc. I en un portfolio es nota molt: com expliquem a la píndola del [portfolio que aconsegueix entrevistes](/guias/portfolio-que-consigue-entrevistas), una demo que es pot obrir val més que qualsevol captura.

## Què passa quan despleguem

Sigui quin sigui el servei, el procés és semblant:

1. **Es descarrega el teu codi**, normalment des del teu repositori de GitHub.
2. **Es construeix** (*build*): s''instal·len les dependències i es genera la versió final, per exemple amb `npm run build`.
3. **Es posa en marxa** en un servidor, amb la seva configuració.
4. **Se li assigna una adreça**, amb HTTPS perquè la connexió vagi xifrada.

Molts serveis repeteixen aquests passos sols cada vegada que puges canvis a `main`. Això es diu **desplegament continu**.

## Tres camins segons el teu projecte

### 1. Una web estàtica o un frontend

Si el teu projecte és HTML, CSS i JavaScript, o un frontend en React, Vue o Angular que no necessita servidor propi, és el més fàcil. Serveis com **GitHub Pages**, **Netlify** o **Vercel** es connecten al teu repositori, executen el build i et donen una adreça en minuts.

És el millor lloc per començar: gairebé sempre tenen una opció gratuïta per a projectes personals.

### 2. Un frontend amb backend i base de dades

Si tens una API en Node, Java o Python i una base de dades, necessites alguna cosa que mantingui el backend encès. Hi ha plataformes que ho fan per tu: els indiques el repositori, com arrencar l''aplicació i quina base de dades fer servir, i elles s''encarreguen del servidor.

Les condicions dels seus plans gratuïts canvien sovint (alguns «adormen» l''aplicació si ningú la fa servir, d''altres limiten les hores). Revisa-les abans de triar i no t''angoixis: per a un portfolio, que funcioni ja n''hi ha prou.

### 3. El teu propi servidor

Pots llogar un servidor virtual (VPS) i muntar-ho tot tu: el sistema, Docker, la base de dades, l''HTTPS i les còpies de seguretat. És més feina i més responsabilitat, però aprens moltíssim de com funciona una aplicació de debò. Et vindrà bé manegar-te amb el [terminal de Linux](/guias/terminal-linux-para-principiantes) i amb [Docker](/guias/docker-para-principiantes).

## El que ningú t''explica al principi

### Les variables d''entorn i els secrets

Les contrasenyes de la base de dades, les claus d''APIs o el correu d''enviament **no van mai al codi**. Van en **variables d''entorn**, que configures al servei on desplegues. Al teu ordinador solen anar en un fitxer `.env`, que s''afegeix a `.gitignore` perquè no arribi mai a GitHub.

```
$ cat .gitignore
node_modules
dist
.env
```

Si mai puges una clau per error, no n''hi ha prou d''esborrar-la al commit següent: continua a l''historial. Canvia-la (genera''n una de nova) com més aviat millor.

### El que funciona en local pot fallar en desplegar

Els errors més típics de la primera vegada:

- **Adreces escrites a mà:** si el teu frontend crida `http://localhost:8080`, a internet no funcionarà. L''adreça de l''API ha de venir d''una variable d''entorn.
- **CORS:** el backend ha de permetre les peticions des de l''adreça real del frontend.
- **Majúscules i minúscules:** al teu ordinador `Logo.png` i `logo.png` poden ser el mateix; en un servidor Linux, no.
- **Versions diferents:** si en local fas servir una versió de Node o de Java i el servidor una altra, el build pot fallar. Indica la versió al teu projecte.

Quan alguna cosa falli, el primer és mirar els **registres** (*logs*) del servei: gairebé sempre diuen exactament què ha passat.

### La base de dades i les còpies

Les dades de la teva aplicació desplegada no són al teu ordinador. Si esborres la base de dades del servidor, es perden. Si deses dades d''altres persones, fes còpies de seguretat des del primer dia.

## Un cas pràctic: el disc que s''omplia sol

Imagina una petita web de comunitat: un frontend en React, un backend en Java, una base de dades PostgreSQL, tot amb Docker en un servidor de 2 GB de memòria. Per actualitzar-la hi ha un script que descarrega els canvis, construeix les imatges de Docker i reinicia l''aplicació. Tot va bé durant setmanes.

Un dia, revisant el servidor, el disc és al 62 % i pujant. La web ocupa poc: les imatges, uns 1,2 GB; la base de dades, menys de 100 MB. Aleshores, què omple el disc?

```
$ docker system df
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          4         4         1.247GB   0B (0%)
Build Cache     385       0         14.83GB   14.09GB
```

La resposta: **gairebé 15 GB de memòria cau de compilació**. Cada vegada que Docker construeix una imatge, desa els passos intermedis per anar més de pressa la vegada següent, però no els esborra mai. Amb cada actualització, la pila creix.

La solució va ser una línia per esborrar la memòria cau de més de tres dies, afegida al final de l''script d''actualitzar perquè es faci sola:

```
$ docker builder prune -f --filter until=72h
```

Va alliberar 8 GB al moment. Des d''aleshores es revisa el servidor un cop per setmana amb `df -h` (disc) i `free -h` (memòria).

La lliçó: **desplegar no s''acaba quan la web funciona**. Cal vigilar l''espai, la memòria, els registres i les còpies. I el que sol omplir un servidor petit no és la teva aplicació, sinó el que s''acumula al seu voltant.

## Com explicar-ho en una entrevista

Tenir el projecte desplegat ja suma, però el que de debò destaca és saber explicar-ho:

- **On és i per què** vas triar aquest servei.
- **Com s''actualitza:** si es desplega sol en pujar a `main` o ho fas tu.
- **Com deses els secrets:** variables d''entorn, mai al codi.
- **Un problema que vas resoldre**, com el del disc. Les històries d''errors resolts diuen molt de com treballes.

## En resum

- **Desplegar** és tenir la teva aplicació funcionant a internet, no només el codi a GitHub.
- **Frontend sense backend:** GitHub Pages, Netlify o Vercel, en minuts.
- **Amb backend i base de dades:** una plataforma que ho gestioni o el teu propi servidor.
- **Els secrets, en variables d''entorn**, i el `.env` a `.gitignore`.
- **Si alguna cosa falla, mira els registres.**
- **Després de desplegar, vigila:** espai, memòria i còpies de seguretat.

## Preguntes freqüents

### He de pagar per desplegar el meu projecte?

Per començar, no: molts serveis tenen opció gratuïta per a projectes personals, sobretot per a frontends. Per a un backend amb base de dades les condicions gratuïtes són més limitades i canvien sovint, així que revisa-les abans de triar.

### Necessito un domini propi?

No. Els serveis et donen una adreça gratuïta, suficient per a un portfolio. Un domini propi queda més professional i costa poc a l''any, però no és imprescindible.

### Què és el desplegament continu?

Que la teva aplicació es desplega sola cada vegada que puges canvis a una branca, normalment `main`. Molts serveis ho fan en connectar el teu repositori. Combinat amb proves automàtiques, evita publicar canvis que trenquen alguna cosa.

### I si trenco la web en desplegar?

Passa a tots els equips. Per això convé desplegar canvis petits, provar abans en local i saber com tornar a la versió anterior: molts serveis ho fan amb un botó, i amb Git sempre pots desfer l''últim canvi i tornar a desplegar.',
        'Deployment for beginners: how to put your project on the internet',
        'What deploying means, where to publish your frontend or backend, environment variables, common mistakes and a practical server case, explained for junior developers and their portfolio.',
        'Your project works on `localhost`, but only you can see it. For a recruiter, your family or the rest of your bootcamp to open it, you need to **deploy** it: put it on a computer connected to the internet, with an address anyone can visit.

Pushing your code to GitHub is not deploying: GitHub stores the code, but it doesn''t run it. Deploying means your application **is running** somewhere. And it shows in a portfolio: as we explain in the guide to a [portfolio that gets interviews](/guias/portfolio-que-consigue-entrevistas), a demo people can open is worth more than any screenshot.

## What happens when you deploy

Whatever the service, the process is similar:

1. **Your code is downloaded**, usually from your GitHub repository.
2. **It is built**: dependencies are installed and the final version is generated, for example with `npm run build`.
3. **It is started** on a server, with its configuration.
4. **It gets an address**, with HTTPS so the connection is encrypted.

Many services repeat these steps automatically every time you push changes to `main`. That is called **continuous deployment**.

## Three paths depending on your project

### 1. A static website or a frontend

If your project is HTML, CSS and JavaScript, or a React, Vue or Angular frontend that doesn''t need its own server, this is the easiest case. Services such as **GitHub Pages**, **Netlify** or **Vercel** connect to your repository, run the build and give you an address in minutes.

It is the best place to start: they almost always have a free option for personal projects.

### 2. A frontend with a backend and a database

If you have an API in Node, Java or Python and a database, you need something that keeps the backend running. Some platforms do this for you: you point them at the repository, tell them how to start the application and which database to use, and they look after the server.

The terms of their free plans change often (some put the application to "sleep" when nobody is using it, others limit the hours). Check them before choosing and don''t worry too much: for a portfolio, working is enough.

### 3. Your own server

You can rent a virtual private server (VPS) and set everything up yourself: the system, Docker, the database, HTTPS and backups. It is more work and more responsibility, but you learn a huge amount about how a real application works. Being comfortable with the [Linux terminal](/guias/terminal-linux-para-principiantes) and [Docker](/guias/docker-para-principiantes) will help.

## What nobody tells you at first

### Environment variables and secrets

Database passwords, API keys or the email account used to send messages **never go in the code**. They go in **environment variables**, which you set up in the service you deploy to. On your computer they usually live in a `.env` file, which is added to `.gitignore` so it never reaches GitHub.

```
$ cat .gitignore
node_modules
dist
.env
```

If you ever push a key by mistake, deleting it in the next commit is not enough: it is still in the history. Change it (generate a new one) as soon as possible.

### What works locally can fail when deployed

The most common mistakes the first time:

- **Hard-coded addresses:** if your frontend calls `http://localhost:8080`, it won''t work on the internet. The API address should come from an environment variable.
- **CORS:** the backend has to allow requests from the frontend''s real address.
- **Upper and lower case:** on your computer `Logo.png` and `logo.png` may be the same file; on a Linux server, they are not.
- **Different versions:** if you use one version of Node or Java locally and the server uses another, the build can fail. State the version in your project.

When something fails, the first thing to do is check the service''s **logs**: they almost always say exactly what happened.

### The database and backups

Your deployed application''s data is not on your computer. If you delete the database on the server, it is gone. If you store other people''s data, make backups from day one.

## A practical case: the disk that kept filling up

Imagine a small community website: a React frontend, a Java backend and a PostgreSQL database, all running with Docker on a server with 2 GB of memory. To update it there is a script that pulls the changes, builds the Docker images and restarts the application. Everything runs smoothly for weeks.

One day, while checking the server, the disk is at 62 % and rising. The website itself takes up little space: the images, about 1.2 GB; the database, under 100 MB. So what is filling the disk?

```
$ docker system df
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          4         4         1.247GB   0B (0%)
Build Cache     385       0         14.83GB   14.09GB
```

The answer: **almost 15 GB of build cache**. Every time Docker builds an image, it keeps the intermediate steps to go faster next time, but it never deletes them. With every update, the pile grows.

The fix was one line to delete cache older than three days, added to the end of the update script so it happens automatically:

```
$ docker builder prune -f --filter until=72h
```

It freed 8 GB straight away. Since then the server is checked once a week with `df -h` (disk) and `free -h` (memory).

The lesson: **deploying doesn''t end when the website works**. You need to keep an eye on space, memory, logs and backups. And what usually fills a small server is not your application, but what piles up around it.

## How to talk about it in an interview

Having your project deployed already counts, but what really stands out is being able to explain it:

- **Where it is and why** you chose that service.
- **How it gets updated:** whether it deploys itself when you push to `main` or you do it by hand.
- **How you store secrets:** environment variables, never in the code.
- **A problem you solved**, like the disk one. Stories about fixed mistakes say a lot about how you work.

## In short

- **Deploying** means having your application running on the internet, not just the code on GitHub.
- **Frontend without a backend:** GitHub Pages, Netlify or Vercel, in minutes.
- **With a backend and a database:** a platform that manages it or your own server.
- **Secrets go in environment variables**, and `.env` goes in `.gitignore`.
- **If something fails, check the logs.**
- **After deploying, keep watch:** space, memory and backups.

## Frequently asked questions

### Do I have to pay to deploy my project?

Not to get started: many services have a free option for personal projects, especially for frontends. For a backend with a database the free terms are more limited and change often, so check them before choosing.

### Do I need my own domain?

No. Services give you a free address, which is enough for a portfolio. Your own domain looks more professional and costs little per year, but it isn''t essential.

### What is continuous deployment?

Your application deploys itself every time you push changes to a branch, usually `main`. Many services do this once you connect your repository. Combined with automated tests, it stops you from publishing changes that break something.

### What if I break the website when deploying?

It happens in every team. That is why it helps to deploy small changes, test locally first and know how to go back to the previous version: many services do it with one button, and with Git you can always undo the last change and deploy again.',
        'Deploy, Despliegue, Hosting, Variables de entorno, Docker, Servidor, Portfolio, GitHub Pages, Junior, Bootcamp',
        'Deploy, Desplegament, Hosting, Variables d''entorn, Docker, Servidor, Portfolio, GitHub Pages, Júnior, Bootcamp',
        'Deployment, Deploy, Hosting, Environment variables, Docker, Server, Portfolio, GitHub Pages, Junior, Bootcamp',
        true, current_timestamp, current_timestamp, current_timestamp);
