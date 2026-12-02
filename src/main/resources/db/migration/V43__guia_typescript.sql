insert into guides (slug, category, title, description, content, title_ca, description_ca, content_ca,
                    title_en, description_en, content_en, keywords, keywords_ca, keywords_en,
                    published, published_at, created_at, updated_at)
values ('typescript-para-principiantes',
        'HERRAMIENTAS',
        'TypeScript para principiantes: qué es, en qué se diferencia de JavaScript y cómo empezar',
        'Qué es TypeScript, por qué lo piden en tantas ofertas junior, cómo se escriben los tipos y cómo empezar a usarlo en tus proyectos paso a paso.',
        'Si miras ofertas de empleo de frontend o de desarrollo web, verás una palabra que aparece una y otra vez junto a JavaScript: **TypeScript**. En agosto de 2025 se convirtió en el **lenguaje más usado de GitHub**, por delante de Python y de JavaScript, según el informe anual Octoverse.

Si estás aprendiendo JavaScript, quizá te preguntes si tienes que aprender otro lenguaje. La buena noticia es que no: TypeScript es JavaScript con un extra. En esta píldora te explicamos cuál, con ejemplos sencillos.

## 1. Qué es TypeScript

TypeScript es **JavaScript con tipos**. Lo creó Microsoft, en un equipo liderado por Anders Hejlsberg (el creador de C#), y lo presentó en octubre de 2012. Todo el código JavaScript que ya sabes escribir es también código TypeScript válido: TypeScript solo añade una forma de indicar **qué tipo de dato es cada cosa** (un texto, un número, una lista…).

Los navegadores no entienden TypeScript. Antes de ejecutarlo, una herramienta lo **revisa** en busca de errores y lo **convierte en JavaScript** normal, que es lo que llega al navegador.

## 2. Por qué lo piden tanto

- **Detecta errores antes de ejecutar el código:** muchos fallos que en JavaScript solo verías al probar la web, TypeScript te los marca mientras escribes.
- **El editor te ayuda mucho más:** VS Code sabe qué propiedades tiene cada objeto y te las sugiere, así que escribes más rápido y con menos erratas.
- **Facilita trabajar en equipo:** los tipos explican qué espera cada función, como una documentación que siempre está al día.
- **Lo usan las herramientas más populares:** React, Next.js y Vue lo admiten de forma oficial, y Angular lo usa como lenguaje principal.

Por eso aparece en tantas ofertas de frontend y de desarrollo web, también en las junior.

## 3. JavaScript y TypeScript, cara a cara

Imagina una función que suma dos números:

- En JavaScript: `function sumar(a, b) { return a + b }`
- Si la llamas así, `sumar("2", 3)`, el resultado es `"23"`: JavaScript une el texto y el número sin avisarte.

La misma función en TypeScript:

- `function sumar(a: number, b: number): number { return a + b }`
- Si escribes `sumar("2", 3)`, el editor lo subraya en rojo **antes de ejecutar nada**: «un texto no es un número».

Ese `: number` es un **tipo**. Es lo único nuevo que vas a escribir.

## 4. Los tipos básicos

- **Texto, números y verdadero o falso:** `let nombre: string = "Lucía"`, `let edad: number = 25`, `let activo: boolean = true`.
- **Listas:** `let lenguajes: string[] = ["JavaScript", "TypeScript"]`.
- **Objetos:** describes su forma una vez con `type` y la reutilizas: `type Usuario = { nombre: string; edad: number }`.
- **Campos opcionales:** con un interrogante, `type Usuario = { nombre: string; github?: string }`, el campo `github` puede no estar.
- **Varias opciones posibles:** `type Estado = "pendiente" | "hecho"`. Si escribes `"hechoo"`, TypeScript te avisa de la errata.

Además, TypeScript **deduce muchos tipos solo**: si escribes `let ciudad = "Barcelona"`, ya sabe que es un texto sin que se lo digas.

## 5. Tu primer proyecto con TypeScript, paso a paso

1. **Instala Node.js** desde su web oficial si aún no lo tienes.
2. **Crea un proyecto con Vite**, la forma más fácil de empezar: escribe `npm create vite@latest` en la terminal y elige React (o Vanilla) con **TypeScript**.
3. **Entra en la carpeta**, instala las dependencias con `npm install` y arranca con `npm run dev`.
4. **Abre el proyecto en VS Code.** Los archivos terminan en `.ts`, o en `.tsx` si usan React.
5. **Comprueba los tipos** cuando quieras con `npx tsc --noEmit`: revisa todo el proyecto sin generar archivos.

¿Ya tienes un proyecto en JavaScript? No hace falta reescribirlo: puedes ir cambiando los archivos de `.js` a `.ts` poco a poco.

**Un atajo con Node.js:** las versiones actuales de Node.js ya pueden ejecutar archivos `.ts` directamente, con `node archivo.ts`. Eso sí, Node.js solo quita los tipos y ejecuta el código: **no revisa si son correctos**. Para eso sigue haciendo falta `tsc` o tu editor.

## 6. Qué trae TypeScript 7

En julio de 2026 salió **TypeScript 7**, la mayor novedad del lenguaje en años: Microsoft ha reescrito la herramienta que revisa y convierte el código en el lenguaje **Go**, y ahora es **unas 10 veces más rápida** en proyectos grandes.

Para ti, que estás empezando, la forma de escribir TypeScript **no cambia**: todo lo de esta píldora sirve igual. Lo que notarás es que el editor y las comprobaciones van más rápido.

## 7. Errores típicos (y cómo evitarlos)

- **Usar `any` para todo:** `any` significa «cualquier cosa» y apaga las comprobaciones. Úsalo solo como último recurso; si no sabes qué tipo poner, prueba con `unknown`.
- **Pelearte con los tipos al principio:** es normal ver muchos errores en rojo las primeras semanas. Lee el mensaje con calma: casi siempre te dice exactamente qué falla.
- **Creer que TypeScript revisa los datos mientras la web funciona:** los tipos desaparecen al convertirse en JavaScript. Si un dato viene de un formulario o de una API, sigue haciendo falta comprobarlo en el código.
- **Querer aprenderlo todo a la vez:** con los tipos básicos de esta píldora ya puedes hacer proyectos reales. Lo avanzado llegará solo.

## 8. Cómo practicar

- **Haz tu próximo proyecto del portfolio en TypeScript** y cuéntalo en el README: es un punto a favor en las entrevistas técnicas.
- **Pasa a TypeScript un proyecto que ya tengas:** es la mejor forma de ver qué errores escondía.
- **Resuelve los retos de [Advent of Code](/guias/advent-of-code-para-principiantes) en TypeScript:** practicas lógica y tipos a la vez.

Y si te atascas con algún error, pregunta en el [foro](/foro): seguro que a alguien le ha pasado lo mismo.

## Preguntas frecuentes

### ¿Tengo que saber JavaScript antes de aprender TypeScript?

Sí, es lo recomendable. TypeScript es JavaScript con tipos, así que primero conviene manejar lo básico de JavaScript (variables, funciones, arrays y objetos). Después, dar el salto a TypeScript es cuestión de días.

### ¿TypeScript sustituye a JavaScript?

No. TypeScript se convierte en JavaScript antes de ejecutarse, así que JavaScript sigue siendo la base. TypeScript es una capa encima que te ayuda a escribirlo con menos errores.

### ¿TypeScript es difícil para principiantes?

Los tipos básicos se aprenden rápido: texto, números, listas y objetos. Al principio verás más errores en rojo, pero precisamente esos avisos son los que te ayudan a aprender y a escribir mejor código.

### ¿Piden TypeScript en las ofertas de empleo junior?

Cada vez más, sobre todo en frontend y desarrollo web con React, Angular o Next.js. Saber lo básico y tener algún proyecto del portfolio en TypeScript te hace destacar.',
        'TypeScript per a principiants: què és, en què es diferencia de JavaScript i com començar',
        'Què és TypeScript, per què el demanen en tantes ofertes júnior, com s’escriuen els tipus i com començar a fer-lo servir en els teus projectes pas a pas.',
        'Si mires ofertes de feina de frontend o de desenvolupament web, veuràs una paraula que apareix una vegada i una altra al costat de JavaScript: **TypeScript**. L’agost del 2025 es va convertir en el **llenguatge més utilitzat de GitHub**, per davant de Python i de JavaScript, segons l’informe anual Octoverse.

Si estàs aprenent JavaScript, potser et preguntes si has d’aprendre un altre llenguatge. La bona notícia és que no: TypeScript és JavaScript amb un extra. En aquesta píndola t’expliquem quin, amb exemples senzills.

## 1. Què és TypeScript

TypeScript és **JavaScript amb tipus**. El va crear Microsoft, en un equip liderat per Anders Hejlsberg (el creador de C#), i el va presentar l’octubre del 2012. Tot el codi JavaScript que ja saps escriure és també codi TypeScript vàlid: TypeScript només hi afegeix una manera d’indicar **quin tipus de dada és cada cosa** (un text, un número, una llista…).

Els navegadors no entenen TypeScript. Abans d’executar-lo, una eina el **revisa** per buscar-hi errors i el **converteix en JavaScript** normal, que és el que arriba al navegador.

## 2. Per què el demanen tant

- **Detecta errors abans d’executar el codi:** molts errors que en JavaScript només veuries en provar el web, TypeScript te’ls marca mentre escrius.
- **L’editor t’ajuda molt més:** VS Code sap quines propietats té cada objecte i te les suggereix, així que escrius més de pressa i amb menys errades.
- **Facilita treballar en equip:** els tipus expliquen què espera cada funció, com una documentació que sempre està al dia.
- **El fan servir les eines més populars:** React, Next.js i Vue l’admeten de manera oficial, i Angular el fa servir com a llenguatge principal.

Per això apareix en tantes ofertes de frontend i de desenvolupament web, també en les júnior.

## 3. JavaScript i TypeScript, cara a cara

Imagina una funció que suma dos números:

- En JavaScript: `function sumar(a, b) { return a + b }`
- Si la crides així, `sumar("2", 3)`, el resultat és `"23"`: JavaScript uneix el text i el número sense avisar-te.

La mateixa funció en TypeScript:

- `function sumar(a: number, b: number): number { return a + b }`
- Si escrius `sumar("2", 3)`, l’editor ho subratlla en vermell **abans d’executar res**: «un text no és un número».

Aquest `: number` és un **tipus**. És l’únic que escriuràs de nou.

## 4. Els tipus bàsics

- **Text, números i cert o fals:** `let nom: string = "Lucía"`, `let edat: number = 25`, `let actiu: boolean = true`.
- **Llistes:** `let llenguatges: string[] = ["JavaScript", "TypeScript"]`.
- **Objectes:** en descrius la forma una vegada amb `type` i la reutilitzes: `type Usuari = { nom: string; edat: number }`.
- **Camps opcionals:** amb un interrogant, `type Usuari = { nom: string; github?: string }`, el camp `github` pot no ser-hi.
- **Diverses opcions possibles:** `type Estat = "pendent" | "fet"`. Si escrius `"fett"`, TypeScript t’avisa de l’errada.

A més, TypeScript **dedueix molts tipus tot sol**: si escrius `let ciutat = "Barcelona"`, ja sap que és un text sense que l’hi diguis.

## 5. El teu primer projecte amb TypeScript, pas a pas

1. **Instal·la Node.js** des del seu web oficial si encara no el tens.
2. **Crea un projecte amb Vite**, la manera més fàcil de començar: escriu `npm create vite@latest` al terminal i tria React (o Vanilla) amb **TypeScript**.
3. **Entra a la carpeta**, instal·la les dependències amb `npm install` i engega-ho amb `npm run dev`.
4. **Obre el projecte a VS Code.** Els fitxers acaben en `.ts`, o en `.tsx` si fan servir React.
5. **Comprova els tipus** quan vulguis amb `npx tsc --noEmit`: revisa tot el projecte sense generar fitxers.

Ja tens un projecte en JavaScript? No cal reescriure’l: pots anar canviant els fitxers de `.js` a `.ts` a poc a poc.

**Una drecera amb Node.js:** les versions actuals de Node.js ja poden executar fitxers `.ts` directament, amb `node fitxer.ts`. Això sí, Node.js només treu els tipus i executa el codi: **no revisa si són correctes**. Per a això cal continuar fent servir `tsc` o el teu editor.

## 6. Què porta TypeScript 7

El juliol del 2026 va sortir **TypeScript 7**, la novetat més gran del llenguatge en anys: Microsoft ha reescrit l’eina que revisa i converteix el codi en el llenguatge **Go**, i ara és **unes 10 vegades més ràpida** en projectes grans.

Per a tu, que estàs començant, la manera d’escriure TypeScript **no canvia**: tot el que hi ha en aquesta píndola serveix igual. El que notaràs és que l’editor i les comprovacions van més de pressa.

## 7. Errors típics (i com evitar-los)

- **Fer servir `any` per a tot:** `any` vol dir «qualsevol cosa» i apaga les comprovacions. Fes-lo servir només com a últim recurs; si no saps quin tipus posar, prova amb `unknown`.
- **Barallar-te amb els tipus al principi:** és normal veure molts errors en vermell les primeres setmanes. Llegeix el missatge amb calma: gairebé sempre et diu exactament què falla.
- **Creure que TypeScript revisa les dades mentre el web funciona:** els tipus desapareixen en convertir-se en JavaScript. Si una dada ve d’un formulari o d’una API, cal continuar comprovant-la al codi.
- **Voler aprendre-ho tot alhora:** amb els tipus bàsics d’aquesta píndola ja pots fer projectes reals. L’avançat arribarà sol.

## 8. Com practicar

- **Fes el teu proper projecte del portfolio en TypeScript** i explica-ho al README: és un punt a favor a les entrevistes tècniques.
- **Passa a TypeScript un projecte que ja tinguis:** és la millor manera de veure quins errors amagava.
- **Resol els reptes d’[Advent of Code](/guias/advent-of-code-para-principiantes) en TypeScript:** practiques lògica i tipus alhora.

I si t’encalles amb algun error, pregunta al [fòrum](/foro): segur que a algú li ha passat el mateix.

## Preguntes freqüents

### He de saber JavaScript abans d’aprendre TypeScript?

Sí, és el recomanable. TypeScript és JavaScript amb tipus, així que primer convé dominar el bàsic de JavaScript (variables, funcions, arrays i objectes). Després, fer el salt a TypeScript és qüestió de dies.

### TypeScript substitueix JavaScript?

No. TypeScript es converteix en JavaScript abans d’executar-se, així que JavaScript continua sent la base. TypeScript és una capa per sobre que t’ajuda a escriure’l amb menys errors.

### TypeScript és difícil per a principiants?

Els tipus bàsics s’aprenen ràpidament: text, números, llistes i objectes. Al principi veuràs més errors en vermell, però precisament aquests avisos són els que t’ajuden a aprendre i a escriure millor codi.

### Demanen TypeScript a les ofertes de feina júnior?

Cada vegada més, sobretot en frontend i desenvolupament web amb React, Angular o Next.js. Saber el bàsic i tenir algun projecte del portfolio en TypeScript et fa destacar.',
        'TypeScript for beginners: what it is, how it differs from JavaScript and how to start',
        'What TypeScript is, why so many junior job ads ask for it, how to write types and how to start using it in your projects step by step.',
        'If you look at frontend or web development job ads, you will see one word that keeps appearing next to JavaScript: **TypeScript**. In August 2025 it became the **most used language on GitHub**, ahead of Python and JavaScript, according to GitHub’s annual Octoverse report.

If you are learning JavaScript, you might wonder whether you need to learn another language. The good news is that you don’t: TypeScript is JavaScript with an extra. In this tech bite we explain what that extra is, with simple examples.

## 1. What TypeScript is

TypeScript is **JavaScript with types**. Microsoft created it, in a team led by Anders Hejlsberg (the creator of C#), and presented it in October 2012. All the JavaScript code you already know how to write is also valid TypeScript: TypeScript just adds a way to say **what type of data each thing is** (a text, a number, a list…).

Browsers don’t understand TypeScript. Before it runs, a tool **checks** it for errors and **turns it into** plain **JavaScript**, which is what reaches the browser.

## 2. Why so many job ads ask for it

- **It catches errors before the code runs:** many bugs you would only see in JavaScript when testing the website, TypeScript flags while you type.
- **Your editor helps you much more:** VS Code knows which properties each object has and suggests them, so you write faster and with fewer typos.
- **It makes teamwork easier:** types explain what each function expects, like documentation that is always up to date.
- **The most popular tools use it:** React, Next.js and Vue officially support it, and Angular uses it as its main language.

That is why it shows up in so many frontend and web development job ads, junior ones included.

## 3. JavaScript and TypeScript, side by side

Imagine a function that adds two numbers:

- In JavaScript: `function sum(a, b) { return a + b }`
- If you call it like this, `sum("2", 3)`, the result is `"23"`: JavaScript joins the text and the number without warning you.

The same function in TypeScript:

- `function sum(a: number, b: number): number { return a + b }`
- If you write `sum("2", 3)`, your editor underlines it in red **before anything runs**: “a string is not a number”.

That `: number` is a **type**. It is the only new thing you will write.

## 4. The basic types

- **Text, numbers and true or false:** `let name: string = "Lucía"`, `let age: number = 25`, `let active: boolean = true`.
- **Lists:** `let languages: string[] = ["JavaScript", "TypeScript"]`.
- **Objects:** you describe their shape once with `type` and reuse it: `type User = { name: string; age: number }`.
- **Optional fields:** with a question mark, `type User = { name: string; github?: string }`, the `github` field may be missing.
- **Several possible options:** `type Status = "pending" | "done"`. If you write `"donee"`, TypeScript warns you about the typo.

On top of that, TypeScript **infers many types on its own**: if you write `let city = "Barcelona"`, it already knows it is a string without you telling it.

## 5. Your first TypeScript project, step by step

1. **Install Node.js** from its official website if you don’t have it yet.
2. **Create a project with Vite**, the easiest way to start: type `npm create vite@latest` in the terminal and choose React (or Vanilla) with **TypeScript**.
3. **Go into the folder**, install the dependencies with `npm install` and start it with `npm run dev`.
4. **Open the project in VS Code.** Files end in `.ts`, or in `.tsx` if they use React.
5. **Check the types** whenever you like with `npx tsc --noEmit`: it checks the whole project without generating files.

Already have a JavaScript project? No need to rewrite it: you can switch files from `.js` to `.ts` little by little.

**A shortcut with Node.js:** current versions of Node.js can run `.ts` files directly, with `node file.ts`. However, Node.js only strips the types and runs the code: **it doesn’t check whether they are correct**. You still need `tsc` or your editor for that.

## 6. What TypeScript 7 brings

In July 2026 **TypeScript 7** came out, the biggest change to the language in years: Microsoft rewrote the tool that checks and converts the code in the **Go** language, and it is now **about 10 times faster** on large projects.

For you, as a beginner, the way you write TypeScript **doesn’t change**: everything in this tech bite still applies. What you will notice is that your editor and the checks run faster.

## 7. Common mistakes (and how to avoid them)

- **Using `any` for everything:** `any` means “anything” and switches off the checks. Use it only as a last resort; if you don’t know which type to use, try `unknown`.
- **Fighting the types at first:** it is normal to see lots of red errors in the first weeks. Read the message calmly: it almost always tells you exactly what is wrong.
- **Thinking TypeScript checks data while the website runs:** types disappear when the code becomes JavaScript. If data comes from a form or an API, you still need to check it in your code.
- **Trying to learn everything at once:** with the basic types in this tech bite you can already build real projects. The advanced parts will come naturally.

## 8. How to practise

- **Build your next portfolio project in TypeScript** and mention it in the README: it counts in your favour in technical interviews.
- **Move a project you already have to TypeScript:** it is the best way to see which bugs it was hiding.
- **Solve the [Advent of Code](/guias/advent-of-code-para-principiantes) challenges in TypeScript:** you practise logic and types at the same time.

And if you get stuck on an error, ask in the [forum](/foro): someone has surely been through the same.

## Frequently asked questions

### Do I need to know JavaScript before learning TypeScript?

Yes, it is recommended. TypeScript is JavaScript with types, so it is best to know the JavaScript basics first (variables, functions, arrays and objects). After that, moving to TypeScript takes just a few days.

### Does TypeScript replace JavaScript?

No. TypeScript is turned into JavaScript before it runs, so JavaScript is still the foundation. TypeScript is a layer on top that helps you write it with fewer errors.

### Is TypeScript hard for beginners?

The basic types are quick to learn: text, numbers, lists and objects. At first you will see more red errors, but those warnings are exactly what help you learn and write better code.

### Do junior job ads ask for TypeScript?

More and more, especially in frontend and web development with React, Angular or Next.js. Knowing the basics and having a portfolio project in TypeScript makes you stand out.',
        'TypeScript, JavaScript, Tipos, Frontend, React, Node.js, VS Code, TypeScript 7, Junior, Portfolio',
        'TypeScript, JavaScript, Tipus, Frontend, React, Node.js, VS Code, TypeScript 7, Júnior, Portfolio',
        'TypeScript, JavaScript, Types, Frontend, React, Node.js, VS Code, TypeScript 7, Junior, Portfolio',
        true, current_timestamp, current_timestamp, current_timestamp);
