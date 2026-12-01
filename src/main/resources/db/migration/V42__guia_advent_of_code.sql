insert into guides (slug, category, title, description, content, title_ca, description_ca, content_ca,
                    title_en, description_en, content_en, keywords, keywords_ca, keywords_en,
                    published, published_at, created_at, updated_at)
values ('advent-of-code-para-principiantes',
        'COMUNIDAD',
        'Advent of Code para principiantes: cómo empezar los retos de programación de diciembre',
        'Qué es Advent of Code, cómo apuntarte, qué lenguaje usar y cómo resolver tu primer reto paso a paso, aunque estés empezando a programar.',
        'Cada 1 de diciembre, miles de personas de todo el mundo abren a la vez una web con un calendario de adviento. Pero detrás de cada día no hay chocolate: hay un **reto de programación**. Es **Advent of Code**, y es una de las mejores excusas del año para practicar.

Si estás empezando, quizá pienses que no es para ti. Lo es. En esta píldora te contamos qué es, cómo funciona y cómo sacarle partido sin agobiarte.

## 1. Qué es Advent of Code

Advent of Code es un calendario de adviento de **retos de programación**. Lo creó **Eric Wastl** en **2015** y desde entonces se celebra cada diciembre. Es **gratis**: solo necesitas una cuenta.

Cada reto cuenta una pequeña historia navideña y te plantea un problema que tienes que resolver con código. La primera edición empezó con unas pocas decenas de personas apuntadas y terminó con **unas 52.000**.

## 2. Cómo funciona

- **Un reto al día:** se desbloquea a medianoche de la costa este de Estados Unidos, que en la España peninsular son **las 6:00 de la mañana**.
- **Doce días:** desde 2025, el evento tiene **12 retos**, del 1 al 12 de diciembre. Antes eran 25. Comprueba en la web si este año cambia algo.
- **Dos partes por reto:** cuando resuelves la primera, se desbloquea la segunda, que usa los mismos datos pero con una vuelta de tuerca.
- **Estrellas:** cada parte resuelta te da una estrella. El objetivo es reunirlas todas.
- **Tus datos son solo tuyos:** el enunciado es igual para todo el mundo, pero cada persona recibe un **archivo de datos distinto**. Por eso no sirve copiar la respuesta de otra persona.

Desde 2025 ya **no hay clasificación mundial**, así que no hay prisa ni presión por ser la persona más rápida. Puedes hacer los retos cuando quieras, aunque sea en enero.

## 3. Qué necesitas saber para empezar

Menos de lo que crees. Para los primeros días te basta con:

- **Leer un archivo de texto** y recorrerlo línea a línea.
- **Variables, condicionales y bucles** (`if`, `for`, `while`).
- **Listas y diccionarios** (o arrays y objetos, según el lenguaje).
- **Convertir texto en números** y hacer operaciones sencillas.

Los retos se van complicando con los días. Es normal que los primeros te salgan y que más adelante te atasques: le pasa a todo el mundo, también a gente con años de experiencia.

## 4. Qué lenguaje usar

El que estés aprendiendo. Advent of Code solo te pide **la respuesta final**, no el código, así que puedes usar cualquier lenguaje.

- **Python:** el más popular para estos retos. Se lee fácil y tiene muchas herramientas para trabajar con texto.
- **JavaScript:** perfecto si vienes de un bootcamp de desarrollo web. Puedes ejecutarlo con Node.js.
- **El lenguaje de tu formación:** Java, C#, PHP… Es una forma estupenda de repasar lo que ya has visto.

Un consejo: **no aprendas un lenguaje nuevo y Advent of Code a la vez**. Usa uno que ya conozcas un poco y céntrate en la lógica.

## 5. Tu primer reto, paso a paso

1. **Crea tu cuenta** en adventofcode.com. Se entra con una cuenta que ya tengas, como GitHub o Google.
2. **Prepara una carpeta** para el evento, con una subcarpeta por día: `dia-01`, `dia-02`…
3. **Lee el enunciado con calma**, dos veces si hace falta. La historia es divertida, pero lo importante es la pregunta final: subráyala.
4. **Prueba con el ejemplo.** Cada enunciado trae un ejemplo pequeño con su solución. Haz que tu código dé ese resultado antes de usar tus datos de verdad.
5. **Descarga tus datos** y guárdalos en un archivo, por ejemplo `input.txt`. En Python puedes leerlo con `open("input.txt").read().splitlines()`.
6. **Escribe la solución poco a poco:** primero lee los datos, luego imprímelos para ver que están bien y después resuelve el problema.
7. **Envía tu respuesta.** Si falla, la web te avisa y puedes volver a intentarlo.
8. **Desbloquea la segunda parte** y repite.

## 6. Qué hacer cuando te atascas

- **Vuelve al ejemplo:** casi siempre el fallo está en un caso que no has tenido en cuenta.
- **Imprime resultados intermedios** para ver qué está haciendo tu código de verdad.
- **Divide el problema** en trozos pequeños y resuelve uno cada vez.
- **Descansa.** Muchas soluciones aparecen al día siguiente, en la ducha o paseando.
- **Pide pistas, no soluciones:** en el [foro de Primer Commit](/foro) o en la comunidad de Reddit del evento (r/adventofcode) hay hilos para cada día. Busca una pista y sigue tú.

## 7. ¿Y la IA?

La propia web de Advent of Code pide **no usar IA para resolver los retos por ti**. Y tiene sentido: el objetivo es que tú practiques.

Lo que sí puedes hacer es usarla como harías con una persona que sabe más: pedirle que te explique un concepto (qué es un diccionario, cómo funciona la recursividad) o que te ayude a entender un error. Si quieres saber cómo usarla bien, tienes nuestra píldora sobre [programar con IA](/guias/programar-con-ia).

## 8. Cómo sacarle partido para tu primer empleo tech

- **Súbelo a GitHub:** un repositorio con tus soluciones demuestra constancia y que sabes resolver problemas. Eso sí, la web pide **no publicar los enunciados ni tus archivos de datos**: sube solo tu código.
- **Escribe un README:** explica qué lenguaje has usado y qué has aprendido cada día.
- **Compártelo en LinkedIn:** contar tu progreso (también lo que no te sale) es una forma natural de darte a conocer.
- **Practica para las entrevistas técnicas:** muchos retos se parecen a los ejercicios de lógica que piden en los procesos de selección para perfiles junior.

## 9. Hazlo en compañía

Advent of Code es mucho más divertido con más gente. Puedes crear una **clasificación privada** e invitar a tu clase del bootcamp, a tu equipo o a la comunidad. Cada clasificación privada puede tener sus propias normas: sin IA, con un lenguaje concreto o sin prisas.

¿Te apuntas? Cuéntanos en el foro qué lenguaje vas a usar y cuántas estrellas consigues.

## Preguntas frecuentes

### ¿Advent of Code es para principiantes?

Sí. Los primeros retos se pueden resolver con lo básico: leer un archivo, bucles, condicionales y listas. Se van complicando con los días, pero no hace falta terminarlos todos para aprender mucho.

### ¿Cuánto cuesta Advent of Code?

Nada. Es gratis: solo necesitas crear una cuenta en adventofcode.com.

### ¿Qué lenguaje de programación es mejor para Advent of Code?

El que estés aprendiendo. Python es el más popular porque se lee fácil y trabaja muy bien con texto, pero puedes usar JavaScript, Java, C# o cualquier otro, porque la web solo te pide la respuesta.

### ¿Puedo hacer los retos de Advent of Code después de diciembre?

Sí. Los retos siguen disponibles cuando termina el evento, y también los de años anteriores, así que puedes hacerlos a tu ritmo durante todo el año.',
        'Advent of Code per a principiants: com començar els reptes de programació de desembre',
        'Què és Advent of Code, com apuntar-t’hi, quin llenguatge fer servir i com resoldre el teu primer repte pas a pas, encara que estiguis començant a programar.',
        'Cada 1 de desembre, milers de persones de tot el món obren alhora una web amb un calendari d’advent. Però darrere de cada dia no hi ha xocolata: hi ha un **repte de programació**. És **Advent of Code**, i és una de les millors excuses de l’any per practicar.

Si estàs començant, potser penses que no és per a tu. Ho és. En aquesta píndola t’expliquem què és, com funciona i com treure’n profit sense agobiar-te.

## 1. Què és Advent of Code

Advent of Code és un calendari d’advent de **reptes de programació**. El va crear **Eric Wastl** el **2015** i des d’aleshores se celebra cada desembre. És **gratuït**: només necessites un compte.

Cada repte explica una petita història nadalenca i et planteja un problema que has de resoldre amb codi. La primera edició va començar amb unes poques desenes de persones apuntades i va acabar amb **unes 52.000**.

## 2. Com funciona

- **Un repte al dia:** es desbloqueja a mitjanit de la costa est dels Estats Units, que a l’Espanya peninsular són **les 6:00 del matí**.
- **Dotze dies:** des del 2025, l’esdeveniment té **12 reptes**, de l’1 al 12 de desembre. Abans n’eren 25. Comprova a la web si aquest any canvia alguna cosa.
- **Dues parts per repte:** quan resols la primera, es desbloqueja la segona, que fa servir les mateixes dades però amb una volta més.
- **Estrelles:** cada part resolta et dona una estrella. L’objectiu és reunir-les totes.
- **Les teves dades són només teves:** l’enunciat és igual per a tothom, però cada persona rep un **fitxer de dades diferent**. Per això no serveix copiar la resposta d’una altra persona.

Des del 2025 ja **no hi ha classificació mundial**, així que no hi ha pressa ni pressió per ser la persona més ràpida. Pots fer els reptes quan vulguis, encara que sigui al gener.

## 3. Què necessites saber per començar

Menys del que creus. Per als primers dies et n’hi ha prou amb:

- **Llegir un fitxer de text** i recórrer-lo línia a línia.
- **Variables, condicionals i bucles** (`if`, `for`, `while`).
- **Llistes i diccionaris** (o arrays i objectes, segons el llenguatge).
- **Convertir text en números** i fer operacions senzilles.

Els reptes es van complicant amb els dies. És normal que els primers et surtin i que més endavant t’encallis: li passa a tothom, també a gent amb anys d’experiència.

## 4. Quin llenguatge fer servir

El que estiguis aprenent. Advent of Code només et demana **la resposta final**, no el codi, així que pots fer servir qualsevol llenguatge.

- **Python:** el més popular per a aquests reptes. Es llegeix fàcilment i té moltes eines per treballar amb text.
- **JavaScript:** perfecte si véns d’un bootcamp de desenvolupament web. El pots executar amb Node.js.
- **El llenguatge de la teva formació:** Java, C#, PHP… És una manera fantàstica de repassar el que ja has vist.

Un consell: **no aprenguis un llenguatge nou i Advent of Code alhora**. Fes servir un que ja coneguis una mica i centra’t en la lògica.

## 5. El teu primer repte, pas a pas

1. **Crea el teu compte** a adventofcode.com. S’hi entra amb un compte que ja tinguis, com GitHub o Google.
2. **Prepara una carpeta** per a l’esdeveniment, amb una subcarpeta per dia: `dia-01`, `dia-02`…
3. **Llegeix l’enunciat amb calma**, dues vegades si cal. La història és divertida, però el que importa és la pregunta final: subratlla-la.
4. **Prova amb l’exemple.** Cada enunciat porta un exemple petit amb la seva solució. Fes que el teu codi doni aquest resultat abans de fer servir les teves dades de veritat.
5. **Descarrega les teves dades** i desa-les en un fitxer, per exemple `input.txt`. En Python el pots llegir amb `open("input.txt").read().splitlines()`.
6. **Escriu la solució a poc a poc:** primer llegeix les dades, després imprimeix-les per veure que són correctes i després resol el problema.
7. **Envia la teva resposta.** Si falla, la web t’avisa i pots tornar-ho a provar.
8. **Desbloqueja la segona part** i repeteix.

## 6. Què fer quan t’encalles

- **Torna a l’exemple:** gairebé sempre l’error és en un cas que no has tingut en compte.
- **Imprimeix resultats intermedis** per veure què fa realment el teu codi.
- **Divideix el problema** en trossos petits i resol-ne un cada vegada.
- **Descansa.** Moltes solucions apareixen l’endemà, a la dutxa o passejant.
- **Demana pistes, no solucions:** al [fòrum de Primer Commit](/foro) o a la comunitat de Reddit de l’esdeveniment (r/adventofcode) hi ha fils per a cada dia. Busca una pista i continua tu.

## 7. I la IA?

La mateixa web d’Advent of Code demana **no fer servir la IA perquè resolgui els reptes per tu**. I té sentit: l’objectiu és que practiquis tu.

El que sí que pots fer és fer-la servir com faries amb una persona que en sap més: demanar-li que t’expliqui un concepte (què és un diccionari, com funciona la recursivitat) o que t’ajudi a entendre un error. Si vols saber com fer-la servir bé, tens la nostra píndola sobre [programar amb IA](/guias/programar-con-ia).

## 8. Com treure’n profit per a la teva primera feina tech

- **Puja-ho a GitHub:** un repositori amb les teves solucions demostra constància i que saps resoldre problemes. Això sí, la web demana **no publicar els enunciats ni els teus fitxers de dades**: puja només el teu codi.
- **Escriu un README:** explica quin llenguatge has fet servir i què has après cada dia.
- **Comparteix-ho a LinkedIn:** explicar el teu progrés (també el que no et surt) és una manera natural de donar-te a conèixer.
- **Practica per a les entrevistes tècniques:** molts reptes s’assemblen als exercicis de lògica que demanen als processos de selecció per a perfils junior.

## 9. Fes-ho en companyia

Advent of Code és molt més divertit amb més gent. Pots crear una **classificació privada** i convidar-hi la teva classe del bootcamp, el teu equip o la comunitat. Cada classificació privada pot tenir les seves pròpies normes: sense IA, amb un llenguatge concret o sense presses.

T’hi apuntes? Explica’ns al fòrum quin llenguatge faràs servir i quantes estrelles aconsegueixes.

## Preguntes freqüents

### Advent of Code és per a principiants?

Sí. Els primers reptes es poden resoldre amb el bàsic: llegir un fitxer, bucles, condicionals i llistes. Es van complicant amb els dies, però no cal acabar-los tots per aprendre molt.

### Quant costa Advent of Code?

Res. És gratuït: només has de crear un compte a adventofcode.com.

### Quin llenguatge de programació és millor per a Advent of Code?

El que estiguis aprenent. Python és el més popular perquè es llegeix fàcilment i treballa molt bé amb text, però pots fer servir JavaScript, Java, C# o qualsevol altre, perquè la web només et demana la resposta.

### Puc fer els reptes d’Advent of Code després de desembre?

Sí. Els reptes continuen disponibles quan acaba l’esdeveniment, i també els d’anys anteriors, així que els pots fer al teu ritme durant tot l’any.',
        'Advent of Code for beginners: how to start the December coding challenges',
        'What Advent of Code is, how to sign up, which language to use and how to solve your first challenge step by step, even if you are just starting to code.',
        'Every 1 December, thousands of people around the world open the same website at the same time: an advent calendar. But behind each day there is no chocolate, there is a **coding challenge**. It is **Advent of Code**, and it is one of the best excuses of the year to practise.

If you are just starting out, you might think it is not for you. It is. In this tech bite we explain what it is, how it works and how to make the most of it without getting overwhelmed.

## 1. What Advent of Code is

Advent of Code is an advent calendar of **coding challenges**. **Eric Wastl** created it in **2015** and it has taken place every December since. It is **free**: all you need is an account.

Each challenge tells a short Christmas story and gives you a problem to solve with code. The first edition started with a few dozen sign-ups and ended with **around 52,000** people.

## 2. How it works

- **One challenge a day:** it unlocks at midnight US Eastern time, which is **6:00 in the morning** in mainland Spain.
- **Twelve days:** since 2025, the event has **12 challenges**, from 1 to 12 December. It used to be 25. Check the website in case anything changes this year.
- **Two parts per challenge:** once you solve the first, the second unlocks. It uses the same data with an extra twist.
- **Stars:** each part you solve earns you a star. The goal is to collect them all.
- **Your data is yours alone:** the puzzle is the same for everyone, but each person gets a **different data file**. That is why copying someone else’s answer won’t work.

Since 2025 there is **no global leaderboard**, so there is no rush and no pressure to be the fastest. You can do the challenges whenever you like, even in January.

## 3. What you need to know to start

Less than you think. For the first days, this is enough:

- **Reading a text file** and going through it line by line.
- **Variables, conditionals and loops** (`if`, `for`, `while`).
- **Lists and dictionaries** (or arrays and objects, depending on the language).
- **Turning text into numbers** and doing simple maths.

The challenges get harder as the days go by. It is normal to solve the first ones and get stuck later: it happens to everyone, including people with years of experience.

## 4. Which language to use

The one you are learning. Advent of Code only asks for **the final answer**, not your code, so you can use any language.

- **Python:** the most popular for these challenges. It is easy to read and has lots of tools for working with text.
- **JavaScript:** perfect if you come from a web development bootcamp. You can run it with Node.js.
- **The language from your course:** Java, C#, PHP… It is a great way to review what you have already learned.

A tip: **don’t learn a new language and do Advent of Code at the same time**. Use one you already know a little and focus on the logic.

## 5. Your first challenge, step by step

1. **Create your account** at adventofcode.com. You sign in with an account you already have, such as GitHub or Google.
2. **Set up a folder** for the event, with a subfolder for each day: `day-01`, `day-02`…
3. **Read the puzzle calmly**, twice if needed. The story is fun, but what matters is the final question: underline it.
4. **Test with the example.** Every puzzle includes a small example with its answer. Make your code produce that result before using your real data.
5. **Download your data** and save it in a file, for example `input.txt`. In Python you can read it with `open("input.txt").read().splitlines()`.
6. **Write the solution bit by bit:** first read the data, then print it to check it is right, and then solve the problem.
7. **Submit your answer.** If it is wrong, the website tells you and you can try again.
8. **Unlock the second part** and repeat.

## 6. What to do when you get stuck

- **Go back to the example:** the bug is almost always in a case you didn’t consider.
- **Print intermediate results** to see what your code is really doing.
- **Split the problem** into small pieces and solve one at a time.
- **Take a break.** Many solutions show up the next day, in the shower or on a walk.
- **Ask for hints, not solutions:** in the [Primer Commit forum](/foro) or in the event’s Reddit community (r/adventofcode) there are threads for each day. Look for a hint and carry on yourself.

## 7. What about AI?

The Advent of Code website itself asks you **not to use AI to solve the challenges for you**. And it makes sense: the goal is for you to practise.

What you can do is use it as you would a person who knows more: ask it to explain a concept (what a dictionary is, how recursion works) or to help you understand an error. If you want to know how to use it well, read our tech bite on [coding with AI](/guias/programar-con-ia).

## 8. How to make it count for your first tech job

- **Put it on GitHub:** a repository with your solutions shows consistency and that you can solve problems. Just remember that the website asks you **not to publish the puzzle text or your data files**: upload only your code.
- **Write a README:** explain which language you used and what you learned each day.
- **Share it on LinkedIn:** talking about your progress (including what you can’t solve yet) is a natural way to get noticed.
- **Practise for technical interviews:** many challenges look like the logic exercises used in hiring processes for junior roles.

## 9. Do it together

Advent of Code is much more fun with other people. You can create a **private leaderboard** and invite your bootcamp class, your team or the community. Each private leaderboard can set its own rules: no AI, a specific language or no rush.

Are you in? Tell us in the forum which language you will use and how many stars you get.

## Frequently asked questions

### Is Advent of Code for beginners?

Yes. The first challenges can be solved with the basics: reading a file, loops, conditionals and lists. They get harder as the days go by, but you don’t need to finish them all to learn a lot.

### How much does Advent of Code cost?

Nothing. It is free: you only need to create an account at adventofcode.com.

### Which programming language is best for Advent of Code?

The one you are learning. Python is the most popular because it is easy to read and works very well with text, but you can use JavaScript, Java, C# or any other, because the website only asks for the answer.

### Can I do the Advent of Code challenges after December?

Yes. The challenges stay available after the event ends, and so do those from previous years, so you can do them at your own pace all year round.',
        'Advent of Code, Retos de programación, Principiantes, Python, JavaScript, Lógica, GitHub, Portfolio, Practicar, Comunidad',
        'Advent of Code, Reptes de programació, Principiants, Python, JavaScript, Lògica, GitHub, Portfolio, Practicar, Comunitat',
        'Advent of Code, Coding challenges, Beginners, Python, JavaScript, Logic, GitHub, Portfolio, Practice, Community',
        true, current_timestamp, current_timestamp, current_timestamp);
