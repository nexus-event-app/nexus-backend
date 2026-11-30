insert into guides (slug, category, title, description, content, title_ca, description_ca, content_ca,
                    title_en, description_en, content_en, keywords, keywords_ca, keywords_en,
                    published, published_at, created_at, updated_at)
values ('programar-con-ia', 'HERRAMIENTAS',
        'Programar con IA siendo principiante: guía de vibe coding, Copilot, Cursor y Claude Code',
        'Cómo programar con IA sin dejar de aprender: qué es el vibe coding, cómo pedirle código a Copilot, Cursor o Claude Code y cómo revisarlo paso a paso.',
        'En febrero de 2025, Andrej Karpathy, uno de los investigadores de IA más conocidos, publicó un mensaje que se hizo viral: hablaba de una nueva forma de programar en la que «te dejas llevar por las vibraciones y te olvidas de que el código existe». Lo llamó **vibe coding**, y el término corrió tanto que el diccionario Collins lo eligió **palabra del año 2025**.

Hoy casi todo el mundo programa con ayuda de la IA. Pero si estás empezando, la pregunta importante no es si usarla, sino **cómo usarla sin dejar de aprender**. En esta píldora te lo explicamos paso a paso.

## 1. Qué significa programar con IA

Programar con IA es usar un modelo de lenguaje para que te ayude a escribir, entender o corregir código. Hay tres formas principales:

- **Chat:** le preguntas en una ventana, como harías con una persona, y copias lo que te sirve.
- **Asistente en el editor:** te sugiere código mientras escribes, línea a línea o función a función. Es lo que hace GitHub Copilot.
- **Agente de código:** recibe una tarea, lee tu proyecto, edita varios archivos y ejecuta comandos por su cuenta. Es lo que hacen Cursor en modo agente o Claude Code.

Cuanto más autónoma es la herramienta, **más importante es que entiendas y revises lo que hace**.

## 2. Las herramientas más usadas

- **GitHub Copilot:** se integra en editores como VS Code y te sugiere código mientras escribes. Tiene un plan gratuito con límites y es gratis para estudiantes verificados.
- **Cursor:** un editor basado en VS Code con la IA integrada: chat, edición de varios archivos y modo agente.
- **Claude Code:** un agente de Anthropic que trabaja desde la terminal. Lee tu proyecto, propone cambios y puede ejecutar comandos.
- **ChatGPT, Claude o Gemini en el navegador:** perfectos para preguntar dudas y pedir explicaciones.

No necesitas todas. Para empezar, con un chat y un asistente en el editor tienes de sobra.

## 3. Qué es el vibe coding (y cuándo tiene sentido)

El **vibe coding** consiste en describir lo que quieres en lenguaje natural y dejar que la IA escriba el código, **sin leerlo en detalle**. El propio Karpathy dijo que funciona para proyectos de fin de semana y prototipos que vas a tirar.

Para aprender, en cambio, tiene un riesgo: si la IA lo escribe todo y tú no lo lees, **no aprendes a programar**, aprendes a pedir. Y en una entrevista técnica o en tu primer trabajo te van a pedir que entiendas, expliques y arregles código.

La idea es usar la IA como **compañera de estudio**, no como piloto automático.

## 4. Lo que dicen los datos

- En la encuesta de Stack Overflow de 2025, el **84 %** de las personas que programan usaba o pensaba usar herramientas de IA, pero el **46 %** no se fiaba de la exactitud de sus respuestas. Solo un 3 % confiaba mucho en ellas.
- Un estudio de METR de 2025 con desarrolladores con experiencia encontró que, en sus propios proyectos, tardaron **un 19 % más** con IA, aunque ellos creían que habían ido más rápido. Buena parte del tiempo se iba en revisar y corregir lo que proponía la herramienta.

La conclusión no es que la IA no sirva, sino que **revisar bien es parte del trabajo**.

## 5. Cómo pedirle bien las cosas

Cuanto mejor le expliques lo que quieres, mejor será la respuesta. Un buen mensaje incluye:

- **Contexto:** el lenguaje y la tecnología, por ejemplo «JavaScript, sin librerías».
- **Qué quieres conseguir**, en una o dos frases.
- **Ejemplos de entrada y salida:** qué datos recibe y qué debe devolver.
- **Restricciones:** lo que no debe hacer o lo que debe tener en cuenta.
- **Que te lo explique:** pídele que comente las partes difíciles o que te diga por qué lo hace así.

Si estás aprendiendo, prueba a pedirle **pistas en lugar de la solución**: «No me des el código, dame una pista para resolverlo yo».

## 6. Ejemplo práctico: pedir, leer, probar y mejorar

Imagina que quieres una función que compruebe si un email tiene un formato válido.

1. **Pídela con contexto:** «En JavaScript, escribe una función `esEmailValido(email)` que devuelva `true` si el texto parece un email y `false` si no. Explícame cada parte».
2. **Léela antes de copiarla.** Pregúntate si entiendes cada línea y qué hace la expresión regular. Si algo no lo entiendes, pídele que te lo explique hasta que puedas contarlo con tus palabras.
3. **Pruébala con casos reales**, también los raros: `ana@correo.com` debería ser válido, y `ana@` o un texto vacío, no. ¿Y un email con espacios al principio? Las pruebas son las que de verdad te dicen si funciona.
4. **Mejórala.** Si falla con algún caso, intenta arreglarlo tú primero y después pídele a la IA que revise tu solución.
5. **Guárdala con un commit** que explique qué has hecho. Si no sabes cómo, tienes nuestra [píldora de Git y GitHub](/guias/git-y-github-para-principiantes).

## 7. Cómo revisar el código que te propone

Antes de aceptar cualquier cambio, repasa esta lista:

- **¿Lo entiendo?** Si no podrías explicarlo en una entrevista, todavía no está listo.
- **¿Funciona?** Ejecútalo y pruébalo con casos normales y extremos.
- **¿Es seguro?** Fíjate en contraseñas o claves escritas en el código, datos del usuario sin validar o consultas a la base de datos montadas a mano con texto.
- **¿Existen las librerías que usa?** Compruébalas en la web oficial (npm, PyPI…) antes de instalarlas.
- **¿Es lo que pedí?** A veces la IA cambia cosas que no le has pedido. Mira bien los cambios antes de guardarlos.

## 8. Errores típicos (y cómo evitarlos)

- **Pegar código que no entiendes:** funciona hoy, pero no sabrás arreglarlo mañana.
- **Librerías inventadas:** un estudio de 2024 analizó 576.000 ejemplos de código generados por 16 modelos de IA y encontró que el **19,7 % de los paquetes que recomendaban no existía**. Algunos atacantes publican paquetes con esos nombres inventados para colar código malicioso, una técnica que se conoce como **slopsquatting**. Antes de instalar nada, comprueba que el paquete existe y que es el que crees.
- **Pasar datos privados a la IA:** no pegues contraseñas, claves de API ni datos personales en un chat.
- **Creer que no se equivoca:** la IA responde con mucha seguridad aunque esté mal. Contrasta con la documentación oficial.
- **Dejar de practicar sin ella:** reserva ratos para programar a mano. Es lo que te harán hacer en muchas pruebas técnicas.

## 9. Cómo usar la IA para aprender más rápido

- **Pídele explicaciones**, no solo soluciones: «explícame este error como si empezara».
- **Úsala para entender mensajes de error:** pégale el error (sin datos privados) y pregúntale qué significa.
- **Pídele ejercicios** de tu nivel y que te corrija sin darte la respuesta.
- **Que te revise el código** que has escrito tú: «¿qué mejorarías y por qué?».
- **Comparte tus dudas en el [foro](/foro):** otras personas te contarán cómo lo usan.

## Preguntas frecuentes

### ¿Puedo aprender a programar solo con IA?

Puedes apoyarte mucho en ella, pero no sustituye aprender los fundamentos. Si no entiendes el código que genera, no sabrás corregirlo ni explicarlo en una entrevista. Úsala para que te explique y te corrija, no para que lo haga todo por ti.

### ¿Qué es el vibe coding?

Es programar describiendo lo que quieres a una IA en lenguaje natural y dejando que escriba el código sin revisarlo en detalle. El término lo acuñó Andrej Karpathy en 2025 y sirve sobre todo para prototipos rápidos, no para aprender ni para proyectos serios.

### ¿Qué herramienta de IA es mejor para empezar a programar?

Para aprender, un chat como ChatGPT, Claude o Gemini para preguntar dudas y un asistente en el editor como GitHub Copilot, que es gratis para estudiantes verificados. Los agentes como Cursor o Claude Code son muy potentes, pero conviene usarlos cuando ya entiendes lo que hacen.

### ¿Las empresas dejan usar IA en las entrevistas técnicas?

Depende de cada empresa: algunas la permiten y otras no. Pregúntalo antes de la prueba. En cualquier caso, te pedirán que expliques tu código, así que entender lo que haces es lo que de verdad cuenta.',
        'Programar amb IA quan comences: guia de vibe coding, Copilot, Cursor i Claude Code',
        'Com programar amb IA sense deixar d’aprendre: què és el vibe coding, com demanar codi a Copilot, Cursor o Claude Code i com revisar-lo pas a pas.',
        'El febrer de 2025, Andrej Karpathy, un dels investigadors d’IA més coneguts, va publicar un missatge que es va fer viral: parlava d’una nova manera de programar en què «et deixes portar per les vibracions i t’oblides que el codi existeix». Ho va anomenar **vibe coding**, i el terme es va estendre tant que el diccionari Collins el va triar **paraula de l’any 2025**.

Avui gairebé tothom programa amb ajuda de la IA. Però si comences, la pregunta important no és si fer-la servir, sinó **com fer-la servir sense deixar d’aprendre**. En aquesta píndola t’ho expliquem pas a pas.

## 1. Què vol dir programar amb IA

Programar amb IA és fer servir un model de llenguatge perquè t’ajudi a escriure, entendre o corregir codi. Hi ha tres maneres principals:

- **Xat:** li preguntes en una finestra, com faries amb una persona, i copies el que et serveix.
- **Assistent a l’editor:** et suggereix codi mentre escrius, línia a línia o funció a funció. És el que fa GitHub Copilot.
- **Agent de codi:** rep una tasca, llegeix el teu projecte, edita diversos fitxers i executa ordres pel seu compte. És el que fan Cursor en mode agent o Claude Code.

Com més autònoma és l’eina, **més important és que entenguis i revisis el que fa**.

## 2. Les eines més utilitzades

- **GitHub Copilot:** s’integra en editors com VS Code i et suggereix codi mentre escrius. Té un pla gratuït amb límits i és gratuït per a estudiants verificats.
- **Cursor:** un editor basat en VS Code amb la IA integrada: xat, edició de diversos fitxers i mode agent.
- **Claude Code:** un agent d’Anthropic que treballa des del terminal. Llegeix el teu projecte, proposa canvis i pot executar ordres.
- **ChatGPT, Claude o Gemini al navegador:** perfectes per preguntar dubtes i demanar explicacions.

No les necessites totes. Per començar, amb un xat i un assistent a l’editor en tens prou.

## 3. Què és el vibe coding (i quan té sentit)

El **vibe coding** consisteix a descriure el que vols en llenguatge natural i deixar que la IA escrigui el codi, **sense llegir-lo amb detall**. El mateix Karpathy va dir que funciona per a projectes de cap de setmana i prototips que llençaràs.

Per aprendre, en canvi, té un risc: si la IA ho escriu tot i tu no ho llegeixes, **no aprens a programar**, aprens a demanar. I en una entrevista tècnica o a la teva primera feina et demanaran que entenguis, expliquis i arreglis codi.

La idea és fer servir la IA com a **companya d’estudi**, no com a pilot automàtic.

## 4. El que diuen les dades

- A l’enquesta de Stack Overflow de 2025, el **84 %** de les persones que programen feia servir o pensava fer servir eines d’IA, però el **46 %** no es refiava de l’exactitud de les seves respostes. Només un 3 % hi confiava molt.
- Un estudi de METR de 2025 amb desenvolupadors amb experiència va trobar que, en els seus propis projectes, van trigar **un 19 % més** amb IA, tot i que creien que havien anat més ràpid. Bona part del temps se n’anava a revisar i corregir el que proposava l’eina.

La conclusió no és que la IA no serveixi, sinó que **revisar bé forma part de la feina**.

## 5. Com demanar-li bé les coses

Com millor li expliquis el que vols, millor serà la resposta. Un bon missatge inclou:

- **Context:** el llenguatge i la tecnologia, per exemple «JavaScript, sense llibreries».
- **Què vols aconseguir**, en una o dues frases.
- **Exemples d’entrada i sortida:** quines dades rep i què ha de retornar.
- **Restriccions:** el que no ha de fer o el que ha de tenir en compte.
- **Que t’ho expliqui:** demana-li que comenti les parts difícils o que et digui per què ho fa així.

Si estàs aprenent, prova de demanar-li **pistes en lloc de la solució**: «No em donis el codi, dona’m una pista per resoldre-ho jo».

## 6. Exemple pràctic: demanar, llegir, provar i millorar

Imagina que vols una funció que comprovi si un correu té un format vàlid.

1. **Demana-la amb context:** «En JavaScript, escriu una funció `esEmailValido(email)` que retorni `true` si el text sembla un correu i `false` si no. Explica’m cada part».
2. **Llegeix-la abans de copiar-la.** Pregunta’t si entens cada línia i què fa l’expressió regular. Si alguna cosa no l’entens, demana-li que te l’expliqui fins que la puguis explicar amb les teves paraules.
3. **Prova-la amb casos reals**, també els estranys: `ana@correo.com` hauria de ser vàlid, i `ana@` o un text buit, no. I un correu amb espais al principi? Les proves són les que de debò et diuen si funciona.
4. **Millora-la.** Si falla amb algun cas, intenta arreglar-ho tu primer i després demana a la IA que revisi la teva solució.
5. **Desa-la amb un commit** que expliqui què has fet. Si no saps com, tens la nostra [píndola de Git i GitHub](/guias/git-y-github-para-principiantes).

## 7. Com revisar el codi que et proposa

Abans d’acceptar qualsevol canvi, repassa aquesta llista:

- **L’entenc?** Si no el podries explicar en una entrevista, encara no està llest.
- **Funciona?** Executa’l i prova’l amb casos normals i extrems.
- **És segur?** Fixa’t en contrasenyes o claus escrites al codi, dades de l’usuari sense validar o consultes a la base de dades muntades a mà amb text.
- **Existeixen les llibreries que fa servir?** Comprova-les al web oficial (npm, PyPI…) abans d’instal·lar-les.
- **És el que he demanat?** De vegades la IA canvia coses que no li has demanat. Mira bé els canvis abans de desar-los.

## 8. Errors típics (i com evitar-los)

- **Enganxar codi que no entens:** funciona avui, però no sabràs arreglar-lo demà.
- **Llibreries inventades:** un estudi de 2024 va analitzar 576.000 exemples de codi generats per 16 models d’IA i va trobar que el **19,7 % dels paquets que recomanaven no existia**. Alguns atacants publiquen paquets amb aquests noms inventats per colar codi maliciós, una tècnica que es coneix com a **slopsquatting**. Abans d’instal·lar res, comprova que el paquet existeix i que és el que creus.
- **Passar dades privades a la IA:** no enganxis contrasenyes, claus d’API ni dades personals en un xat.
- **Creure que no s’equivoca:** la IA respon amb molta seguretat encara que estigui malament. Contrasta-ho amb la documentació oficial.
- **Deixar de practicar sense ella:** reserva estones per programar a mà. És el que et faran fer en moltes proves tècniques.

## 9. Com fer servir la IA per aprendre més ràpid

- **Demana-li explicacions**, no només solucions: «explica’m aquest error com si comencés».
- **Fes-la servir per entendre missatges d’error:** enganxa-li l’error (sense dades privades) i pregunta-li què vol dir.
- **Demana-li exercicis** del teu nivell i que et corregeixi sense donar-te la resposta.
- **Que et revisi el codi** que has escrit tu: «què milloraries i per què?».
- **Comparteix els teus dubtes al [fòrum](/foro):** altres persones t’explicaran com la fan servir.

## Preguntes freqüents

### Puc aprendre a programar només amb IA?

Pots recolzar-t’hi molt, però no substitueix aprendre els fonaments. Si no entens el codi que genera, no el sabràs corregir ni explicar en una entrevista. Fes-la servir perquè t’expliqui i et corregeixi, no perquè ho faci tot per tu.

### Què és el vibe coding?

És programar descrivint el que vols a una IA en llenguatge natural i deixant que escrigui el codi sense revisar-lo amb detall. El terme el va encunyar Andrej Karpathy el 2025 i serveix sobretot per a prototips ràpids, no per aprendre ni per a projectes seriosos.

### Quina eina d’IA és millor per començar a programar?

Per aprendre, un xat com ChatGPT, Claude o Gemini per preguntar dubtes i un assistent a l’editor com GitHub Copilot, que és gratuït per a estudiants verificats. Els agents com Cursor o Claude Code són molt potents, però convé fer-los servir quan ja entens el que fan.

### Les empreses deixen fer servir IA a les entrevistes tècniques?

Depèn de cada empresa: algunes la permeten i d’altres no. Pregunta-ho abans de la prova. En qualsevol cas, et demanaran que expliquis el teu codi, així que entendre el que fas és el que de debò compta.',
        'Coding with AI as a beginner: a guide to vibe coding, Copilot, Cursor and Claude Code',
        'How to code with AI without stopping learning: what vibe coding is, how to ask Copilot, Cursor or Claude Code for code and how to review it step by step.',
        'In February 2025, Andrej Karpathy, one of the best-known AI researchers, posted a message that went viral: he described a new way of programming where you “fully give in to the vibes and forget that the code even exists”. He called it **vibe coding**, and the term spread so widely that Collins Dictionary named it **Word of the Year 2025**.

Today almost everyone codes with help from AI. But if you are just starting, the important question is not whether to use it, but **how to use it without stopping learning**. In this tech bite we explain it step by step.

## 1. What coding with AI means

Coding with AI means using a language model to help you write, understand or fix code. There are three main ways:

- **Chat:** you ask in a window, as you would ask a person, and copy what is useful.
- **Assistant in the editor:** it suggests code as you type, line by line or function by function. That is what GitHub Copilot does.
- **Coding agent:** it gets a task, reads your project, edits several files and runs commands on its own. That is what Cursor in agent mode or Claude Code do.

The more autonomous the tool, **the more important it is that you understand and review what it does**.

## 2. The most popular tools

- **GitHub Copilot:** it works inside editors such as VS Code and suggests code as you type. It has a free plan with limits and is free for verified students.
- **Cursor:** an editor based on VS Code with AI built in: chat, multi-file editing and agent mode.
- **Claude Code:** an agent from Anthropic that works from the terminal. It reads your project, proposes changes and can run commands.
- **ChatGPT, Claude or Gemini in the browser:** perfect for asking questions and getting explanations.

You don’t need all of them. To start, a chat and an assistant in your editor are more than enough.

## 3. What vibe coding is (and when it makes sense)

**Vibe coding** means describing what you want in plain language and letting the AI write the code **without reading it in detail**. Karpathy himself said it works for weekend projects and throwaway prototypes.

For learning, however, it has a risk: if the AI writes everything and you don’t read it, **you don’t learn to code**, you learn to ask. And in a technical interview or your first job you will be asked to understand, explain and fix code.

The idea is to use AI as a **study partner**, not as an autopilot.

## 4. What the data says

- In the 2025 Stack Overflow survey, **84%** of developers were using or planning to use AI tools, but **46%** did not trust the accuracy of their answers. Only 3% highly trusted them.
- A 2025 METR study with experienced developers found that, on their own projects, they took **19% longer** with AI, even though they believed they had been faster. Much of the time went into reviewing and fixing what the tool suggested.

The takeaway is not that AI is useless, but that **reviewing carefully is part of the job**.

## 5. How to ask it well

The better you explain what you want, the better the answer. A good message includes:

- **Context:** the language and technology, for example “JavaScript, no libraries”.
- **What you want to achieve**, in one or two sentences.
- **Input and output examples:** what data it receives and what it should return.
- **Constraints:** what it must not do or what it must take into account.
- **An explanation:** ask it to comment the tricky parts or tell you why it does it that way.

If you are learning, try asking for **hints instead of the solution**: “Don’t give me the code, give me a hint so I can solve it myself”.

## 6. Practical example: ask, read, test and improve

Imagine you want a function that checks whether an email has a valid format.

1. **Ask with context:** “In JavaScript, write a function `esEmailValido(email)` that returns `true` if the text looks like an email and `false` if not. Explain each part”.
2. **Read it before copying it.** Ask yourself whether you understand every line and what the regular expression does. If something is unclear, ask it to explain until you can put it in your own words.
3. **Test it with real cases**, including odd ones: `ana@correo.com` should be valid, while `ana@` or an empty text should not. What about an email with leading spaces? Tests are what really tell you whether it works.
4. **Improve it.** If it fails on a case, try to fix it yourself first and then ask the AI to review your solution.
5. **Save it with a commit** that explains what you did. If you are not sure how, see our [Git and GitHub tech bite](/guias/git-y-github-para-principiantes).

## 7. How to review the code it suggests

Before accepting any change, go through this list:

- **Do I understand it?** If you couldn’t explain it in an interview, it is not ready yet.
- **Does it work?** Run it and test it with normal and edge cases.
- **Is it secure?** Look out for passwords or keys written in the code, unvalidated user data or database queries built by hand from text.
- **Do the libraries it uses exist?** Check them on the official site (npm, PyPI…) before installing them.
- **Is it what I asked for?** Sometimes the AI changes things you didn’t ask for. Look carefully at the changes before saving them.

## 8. Common mistakes (and how to avoid them)

- **Pasting code you don’t understand:** it works today, but you won’t know how to fix it tomorrow.
- **Made-up libraries:** a 2024 study analysed 576,000 code samples generated by 16 AI models and found that **19.7% of the packages they recommended did not exist**. Some attackers publish packages under those made-up names to sneak in malicious code, a technique known as **slopsquatting**. Before installing anything, check that the package exists and is the one you think.
- **Sharing private data with the AI:** don’t paste passwords, API keys or personal data into a chat.
- **Believing it never gets things wrong:** the AI answers with great confidence even when it is wrong. Check against the official documentation.
- **No longer practising without it:** set aside time to code by hand. That is what many technical tests will ask you to do.

## 9. How to use AI to learn faster

- **Ask for explanations**, not just solutions: “explain this error as if I were a beginner”.
- **Use it to understand error messages:** paste the error (without private data) and ask what it means.
- **Ask for exercises** at your level and for corrections without giving you the answer.
- **Have it review code** you wrote yourself: “what would you improve and why?”.
- **Share your questions in the [forum](/foro):** other people will tell you how they use it.

## Frequently asked questions

### Can I learn to code with AI alone?

You can rely on it a lot, but it does not replace learning the fundamentals. If you don’t understand the code it generates, you won’t be able to fix it or explain it in an interview. Use it to explain and correct, not to do everything for you.

### What is vibe coding?

It is programming by describing what you want to an AI in plain language and letting it write the code without reviewing it in detail. Andrej Karpathy coined the term in 2025, and it is mostly useful for quick prototypes, not for learning or serious projects.

### Which AI tool is best to start coding?

For learning, a chat such as ChatGPT, Claude or Gemini to ask questions and an assistant in your editor such as GitHub Copilot, which is free for verified students. Agents such as Cursor or Claude Code are very powerful, but it is better to use them once you understand what they do.

### Do companies allow AI in technical interviews?

It depends on the company: some allow it and others don’t. Ask before the test. Either way, you will be asked to explain your code, so understanding what you do is what really counts.',
        'Programar con IA, Vibe coding, GitHub Copilot, Cursor, Claude Code, Prompts, Revisar código, Seguridad, Aprender a programar, Primer empleo',
        'Programar amb IA, Vibe coding, GitHub Copilot, Cursor, Claude Code, Prompts, Revisar codi, Seguretat, Aprendre a programar, Primera feina',
        'Coding with AI, Vibe coding, GitHub Copilot, Cursor, Claude Code, Prompts, Code review, Security, Learn to code, First job',
        true, current_timestamp, current_timestamp, current_timestamp);
