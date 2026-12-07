insert into guides (slug, category, title, description, content, title_ca, description_ca, content_ca,
                    title_en, description_en, content_en, keywords, keywords_ca, keywords_en,
                    published, published_at, created_at, updated_at)
values ('ciberseguridad-basica-para-principiantes', 'PRIMEROS_PASOS',
        'Ciberseguridad básica para principiantes: protege tus cuentas y tu código desde el primer día',
        'Qué es la ciberseguridad, cómo reconocer el phishing y las ofertas de empleo falsas, y qué buenas prácticas te piden en tu primer empleo tech, aunque no quieras dedicarte a la seguridad.',
        'No hace falta querer ser hacker para que la ciberseguridad te importe. Si programas, tienes cuentas en GitHub, buscas tu primer empleo tech o subes proyectos a tu portfolio, ya formas parte del juego. Y en las entrevistas junior cada vez se valora más saber lo básico.

En esta píldora te contamos los conceptos que necesitas desde el primer día, sin tecnicismos.

## 1. Qué es la ciberseguridad

La ciberseguridad es el conjunto de prácticas que protegen los sistemas, las redes y los datos frente a accesos y usos indebidos. Se suele resumir en tres ideas:

- **Confidencialidad:** que solo vea la información quien debe verla.
- **Integridad:** que nadie pueda cambiarla sin permiso.
- **Disponibilidad:** que esté accesible cuando se necesita.

Casi todo lo que verás en esta guía protege una de estas tres cosas.

## 2. Contraseñas: largas, únicas y en un gestor

- **Una contraseña distinta para cada servicio.** Si se filtra una, el resto siguen a salvo.
- **Mejor larga que rara:** una frase de varias palabras es más segura y fácil de recordar que una palabra corta llena de símbolos.
- **Usa un gestor de contraseñas.** Las crea y las recuerda por ti; tú solo memorizas una.

## 3. Verificación en dos pasos

La **verificación en dos pasos** (también llamada 2FA o MFA) pide algo más que la contraseña: un código de una aplicación, una llave física o una notificación en el móvil. Aunque alguien consiga tu contraseña, no podrá entrar.

Actívala al menos en tu correo, en GitHub y en LinkedIn: son las cuentas más valiosas cuando buscas empleo.

## 4. Phishing y ofertas de empleo falsas

El **phishing** es un engaño para que entregues tus datos o instales algo: un correo, un mensaje o una web que se hace pasar por alguien de confianza.

Cuando buscas tu primer empleo tech conviene tener especial cuidado con las **ofertas falsas**. Desconfía si:

- Te piden **dinero** para un curso, un equipo o una «formación obligatoria».
- Te piden tu **DNI o tus datos bancarios** antes de cualquier entrevista.
- Te mandan una **prueba técnica** que hay que descargar y ejecutar sin poder ver el código.
- Hay **prisa y presión** («responde hoy o pierdes el puesto»).
- El correo viene de una dirección que **no coincide** con la web de la empresa.

Ante la duda, busca la empresa por tu cuenta y escribe por su canal oficial.

## 5. HTTPS, wifis públicas y actualizaciones

- **HTTPS** (el candado del navegador) cifra lo que envías a una web. Nunca escribas contraseñas en una web sin él.
- En **wifis públicas**, evita entrar en cuentas importantes o usa una **VPN** de confianza.
- **Actualiza** el sistema, el navegador y tus programas: muchas actualizaciones corrigen fallos de seguridad.

## 6. Seguridad al programar

Esto es lo que más te van a valorar en tu primer empleo:

- **Nunca subas secretos al repositorio:** contraseñas, claves de API o tokens van en variables de entorno o en un archivo `.env` incluido en el `.gitignore`.
- **Si se te escapa una clave, cámbiala.** Borrarla del código no basta: queda en el historial de Git.
- **No te fíes de lo que escribe la persona usuaria:** valida los datos en el servidor y usa consultas parametrizadas para evitar la **inyección SQL**.
- **Escapa lo que muestras en la web** para evitar el **XSS**, que es cuando alguien consigue ejecutar su código en la página de otra persona.
- **Revisa tus dependencias:** herramientas como `npm audit` avisan de librerías con fallos conocidos.
- **Échale un vistazo al OWASP Top 10:** la lista de los riesgos más comunes en aplicaciones web.

## 7. Si quieres dedicarte a la ciberseguridad

Es un sector con mucha demanda y con puertas de entrada para perfiles junior:

- **Analista de seguridad (SOC):** vigila los sistemas y responde a incidentes.
- **Pentesting o hacking ético:** busca fallos antes de que los encuentren otras personas.
- **Gobierno, riesgo y cumplimiento (GRC):** normas, auditorías y protección de datos.

Para empezar, ayudan mucho las bases de redes, Linux y algo de programación. Y para practicar, los **CTF** (retos de «captura la bandera») y las plataformas con laboratorios guiados.

Una regla de oro: **practica solo en sistemas propios o en entornos preparados para ello.** Atacar un sistema sin permiso es delito, aunque sea «para aprender».

## 8. Cómo practicar

- Activa hoy la verificación en dos pasos en tu correo y en GitHub.
- Revisa tus repositorios públicos por si hay alguna clave o contraseña olvidada.
- Pon a prueba lo que sabes con la temática de ciberseguridad de [Alfabyte](/alfabyte?tema=cyber), el abecedario tech.
- Y si tienes dudas, pregunta en el [foro](/foro): seguro que a alguien le ha pasado lo mismo.

## Preguntas frecuentes

### ¿Necesito saber ciberseguridad para mi primer empleo tech?

No te pedirán ser especialista, pero sí las buenas prácticas básicas: no subir secretos al repositorio, validar los datos y conocer riesgos como la inyección SQL o el XSS. Mencionarlo en una entrevista suma puntos.

### ¿Es legal aprender hacking?

Aprender sí, y hay muchas plataformas pensadas para ello. Lo que no es legal es probar ataques en sistemas que no son tuyos o para los que no tienes permiso por escrito.

### ¿Qué hago si he subido una contraseña o una clave a GitHub?

Cámbiala o revócala cuanto antes, porque aunque la borres sigue en el historial. Después, guárdala en una variable de entorno y añade el archivo de configuración al `.gitignore`.',
        'Ciberseguretat bàsica per a principiants: protegeix els teus comptes i el teu codi des del primer dia',
        'Què és la ciberseguretat, com reconèixer el phishing i les ofertes de feina falses, i quines bones pràctiques et demanen a la primera feina tech, encara que no et vulguis dedicar a la seguretat.',
        'No cal voler ser hacker perquè la ciberseguretat t’importi. Si programes, tens comptes a GitHub, busques la teva primera feina tech o puges projectes al teu portfolio, ja formes part del joc. I a les entrevistes júnior cada vegada es valora més saber-ne el bàsic.

En aquesta píndola t’expliquem els conceptes que necessites des del primer dia, sense tecnicismes.

## 1. Què és la ciberseguretat

La ciberseguretat és el conjunt de pràctiques que protegeixen els sistemes, les xarxes i les dades davant d’accessos i usos indeguts. Se sol resumir en tres idees:

- **Confidencialitat:** que només vegi la informació qui l’ha de veure.
- **Integritat:** que ningú la pugui canviar sense permís.
- **Disponibilitat:** que sigui accessible quan cal.

Gairebé tot el que veuràs en aquesta guia protegeix una d’aquestes tres coses.

## 2. Contrasenyes: llargues, úniques i en un gestor

- **Una contrasenya diferent per a cada servei.** Si se’n filtra una, la resta continuen protegides.
- **Millor llarga que estranya:** una frase de diverses paraules és més segura i fàcil de recordar que una paraula curta plena de símbols.
- **Fes servir un gestor de contrasenyes.** Les crea i les recorda per tu; tu només en memoritzes una.

## 3. Verificació en dos passos

La **verificació en dos passos** (també anomenada 2FA o MFA) demana alguna cosa més que la contrasenya: un codi d’una aplicació, una clau física o una notificació al mòbil. Encara que algú aconsegueixi la teva contrasenya, no podrà entrar.

Activa-la com a mínim al correu, a GitHub i a LinkedIn: són els comptes més valuosos quan busques feina.

## 4. Phishing i ofertes de feina falses

El **phishing** és un engany perquè lliuris les teves dades o instal·lis alguna cosa: un correu, un missatge o un web que es fa passar per algú de confiança.

Quan busques la primera feina tech convé estar especialment alerta amb les **ofertes falses**. Desconfia’n si:

- Et demanen **diners** per a un curs, un equip o una «formació obligatòria».
- Et demanen el **DNI o les dades bancàries** abans de cap entrevista.
- T’envien una **prova tècnica** que cal descarregar i executar sense poder veure’n el codi.
- Hi ha **pressa i pressió** («respon avui o perds el lloc»).
- El correu ve d’una adreça que **no coincideix** amb el web de l’empresa.

En cas de dubte, busca l’empresa pel teu compte i escriu-li pel canal oficial.

## 5. HTTPS, wifis públiques i actualitzacions

- **HTTPS** (el cadenat del navegador) xifra el que envies a un web. No escriguis mai contrasenyes en un web sense.
- A les **wifis públiques**, evita entrar a comptes importants o fes servir una **VPN** de confiança.
- **Actualitza** el sistema, el navegador i els programes: moltes actualitzacions corregeixen errors de seguretat.

## 6. Seguretat en programar

Això és el que més et valoraran a la primera feina:

- **No pugis mai secrets al repositori:** contrasenyes, claus d’API o tokens van en variables d’entorn o en un fitxer `.env` inclòs al `.gitignore`.
- **Si se t’escapa una clau, canvia-la.** Esborrar-la del codi no n’hi ha prou: queda a l’historial de Git.
- **No et refiïs del que escriu la persona usuària:** valida les dades al servidor i fes servir consultes parametritzades per evitar la **injecció SQL**.
- **Escapa el que mostres al web** per evitar l’**XSS**, que és quan algú aconsegueix executar el seu codi a la pàgina d’una altra persona.
- **Revisa les dependències:** eines com `npm audit` avisen de llibreries amb errors coneguts.
- **Fes un cop d’ull a l’OWASP Top 10:** la llista dels riscos més comuns en aplicacions web.

## 7. Si et vols dedicar a la ciberseguretat

És un sector amb molta demanda i amb portes d’entrada per a perfils júnior:

- **Analista de seguretat (SOC):** vigila els sistemes i respon als incidents.
- **Pentesting o hacking ètic:** busca errors abans que els trobin altres persones.
- **Govern, risc i compliment (GRC):** normes, auditories i protecció de dades.

Per començar, ajuden molt les bases de xarxes, Linux i una mica de programació. I per practicar, els **CTF** (reptes de «captura la bandera») i les plataformes amb laboratoris guiats.

Una regla d’or: **practica només en sistemes propis o en entorns preparats per a això.** Atacar un sistema sense permís és delicte, encara que sigui «per aprendre».

## 8. Com practicar

- Activa avui la verificació en dos passos al correu i a GitHub.
- Revisa els teus repositoris públics per si hi ha alguna clau o contrasenya oblidada.
- Posa a prova el que saps amb la temàtica de ciberseguretat d’[Alfabyte](/alfabyte?tema=cyber), l’abecedari tech.
- I si tens dubtes, pregunta al [fòrum](/foro): segur que a algú li ha passat el mateix.

## Preguntes freqüents

### Necessito saber ciberseguretat per a la meva primera feina tech?

No et demanaran ser especialista, però sí les bones pràctiques bàsiques: no pujar secrets al repositori, validar les dades i conèixer riscos com la injecció SQL o l’XSS. Esmentar-ho en una entrevista suma punts.

### És legal aprendre hacking?

Aprendre’n sí, i hi ha moltes plataformes pensades per a això. El que no és legal és provar atacs en sistemes que no són teus o per als quals no tens permís per escrit.

### Què faig si he pujat una contrasenya o una clau a GitHub?

Canvia-la o revoca-la com més aviat millor, perquè encara que l’esborris continua a l’historial. Després, desa-la en una variable d’entorn i afegeix el fitxer de configuració al `.gitignore`.',
        'Cybersecurity basics for beginners: protect your accounts and your code from day one',
        'What cybersecurity is, how to spot phishing and fake job offers, and which good practices your first tech job expects, even if you do not want to work in security.',
        'You don’t need to want to be a hacker for cybersecurity to matter to you. If you code, have a GitHub account, are looking for your first tech job or upload projects to your portfolio, you are already part of the game. And junior interviews increasingly value knowing the basics.

In this tech bite we cover the concepts you need from day one, without jargon.

## 1. What cybersecurity is

Cybersecurity is the set of practices that protect systems, networks and data from unauthorised access and misuse. It is often summed up in three ideas:

- **Confidentiality:** only those who should see the information can see it.
- **Integrity:** nobody can change it without permission.
- **Availability:** it is accessible when it is needed.

Almost everything in this guide protects one of these three things.

## 2. Passwords: long, unique and in a manager

- **A different password for every service.** If one leaks, the rest stay safe.
- **Long beats weird:** a phrase of several words is safer and easier to remember than a short word full of symbols.
- **Use a password manager.** It creates and remembers them for you; you only memorise one.

## 3. Two-step verification

**Two-step verification** (also called 2FA or MFA) asks for something more than your password: a code from an app, a physical key or a notification on your phone. Even if someone gets your password, they won’t get in.

Turn it on at least for your email, GitHub and LinkedIn: they are your most valuable accounts when job hunting.

## 4. Phishing and fake job offers

**Phishing** is a trick to get you to hand over your data or install something: an email, a message or a website pretending to be someone you trust.

When you are looking for your first tech job, watch out for **fake job offers**. Be suspicious if:

- They ask you for **money** for a course, equipment or “mandatory training”.
- They ask for your **ID or bank details** before any interview.
- They send you a **technical test** you have to download and run without being able to see the code.
- There is **rush and pressure** (“reply today or lose the job”).
- The email comes from an address that **doesn’t match** the company’s website.

When in doubt, look the company up yourself and contact it through its official channel.

## 5. HTTPS, public wifi and updates

- **HTTPS** (the padlock in your browser) encrypts what you send to a website. Never type passwords on a site without it.
- On **public wifi**, avoid logging into important accounts or use a trusted **VPN**.
- **Update** your system, browser and programs: many updates fix security flaws.

## 6. Security when you code

This is what your first job will value most:

- **Never commit secrets to the repository:** passwords, API keys and tokens go in environment variables or in a `.env` file listed in `.gitignore`.
- **If a key slips out, change it.** Deleting it from the code is not enough: it stays in the Git history.
- **Don’t trust what users type:** validate data on the server and use parameterised queries to prevent **SQL injection**.
- **Escape what you show on the page** to prevent **XSS**, which is when someone manages to run their code on another person’s page.
- **Check your dependencies:** tools like `npm audit` warn you about libraries with known flaws.
- **Have a look at the OWASP Top 10:** the list of the most common risks in web applications.

## 7. If you want to work in cybersecurity

It is a field in high demand, with entry points for junior profiles:

- **Security analyst (SOC):** monitors systems and responds to incidents.
- **Pentesting or ethical hacking:** finds flaws before other people do.
- **Governance, risk and compliance (GRC):** standards, audits and data protection.

To get started, a grounding in networks, Linux and some programming helps a lot. And to practise, try **CTFs** (“capture the flag” challenges) and platforms with guided labs.

A golden rule: **only practise on your own systems or on environments built for it.** Attacking a system without permission is a crime, even if it is “to learn”.

## 8. How to practise

- Turn on two-step verification for your email and GitHub today.
- Check your public repositories for any forgotten key or password.
- Test what you know with the cybersecurity theme of [Alfabyte](/alfabyte?tema=cyber), the tech alphabet.
- And if you have questions, ask in the [forum](/foro): someone has surely been through the same.

## Frequently asked questions

### Do I need cybersecurity for my first tech job?

Nobody will expect you to be a specialist, but they will expect the basic good practices: not committing secrets, validating data and knowing risks such as SQL injection or XSS. Mentioning it in an interview earns you points.

### Is it legal to learn hacking?

Learning it is, and there are many platforms built for that. What is not legal is trying attacks on systems that are not yours or that you don’t have written permission to test.

### What do I do if I pushed a password or a key to GitHub?

Change or revoke it as soon as possible, because even if you delete it, it stays in the history. Then store it in an environment variable and add the configuration file to `.gitignore`.',
        'Ciberseguridad, Phishing, Contraseñas, Verificación en dos pasos, Ofertas falsas, OWASP, Inyección SQL, XSS, Primer empleo, Junior',
        'Ciberseguretat, Phishing, Contrasenyes, Verificació en dos passos, Ofertes falses, OWASP, Injecció SQL, XSS, Primera feina, Júnior',
        'Cybersecurity, Phishing, Passwords, Two-step verification, Fake job offers, OWASP, SQL injection, XSS, First job, Junior',
        true, current_timestamp, current_timestamp, current_timestamp);
