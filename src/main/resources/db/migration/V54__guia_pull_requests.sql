insert into guides (slug, category, title, description, content, title_ca, description_ca, content_ca,
                    title_en, description_en, content_en, keywords, keywords_ca, keywords_en,
                    published, published_at, created_at, updated_at)
values ('pull-requests-y-revision-de-codigo',
        'HERRAMIENTAS',
        'Pull requests en equipo: cómo trabajar con Git en tu primer empleo tech',
        'Ramas, commits, pull requests y revisión de código explicados para perfiles junior: cómo abrir una buena PR, responder a los comentarios y revisar el código de tu equipo.',
        'En los tutoriales sueles trabajar sin equipo, directamente en `main`. En tu primer empleo tech es distinto: nadie sube cambios a `main` sin que otra persona los revise. La herramienta para eso es la *pull request* (en GitLab, *merge request*), y saber usarla bien es de lo primero que se nota cuando entras en un equipo.

Si todavía no te manejas con `git add`, `git commit` y `git push`, empieza por la píldora de [Git y GitHub para principiantes](/guias/git-y-github-para-principiantes) y vuelve después.

## Qué es una pull request

Una pull request (PR) es una petición para incorporar los cambios de tu rama a la rama principal. No es solo un trámite: es el sitio donde el equipo ve qué has cambiado, lo comenta y decide si está listo.

Sirve para tres cosas:

- **Detectar errores** antes de que lleguen a producción.
- **Compartir conocimiento:** quien revisa aprende tu parte del código, y tú aprendes de sus comentarios.
- **Dejar historia:** dentro de un año, la PR explica por qué se hizo ese cambio.

## El flujo paso a paso

### 1. Crea una rama para tu tarea

Parte siempre de `main` actualizado y crea una rama con un nombre que diga qué haces:

```
$ git switch main
$ git pull
$ git switch -c arreglar-boton-enviar
```

Una rama por tarea. Si mezclas dos cambios en la misma rama, la revisión se complica.

### 2. Haz commits pequeños y con sentido

```
$ git add src/Formulario.jsx
$ git commit -m "Desactiva el botón Enviar mientras se envía el formulario"
```

Un buen mensaje de commit dice qué cambia y, si no es evidente, por qué. «Arreglos» o «cambios» no ayudan a nadie.

### 3. Sube la rama y abre la pull request

```
$ git push -u origin arreglar-boton-enviar
```

GitHub te mostrará un botón para abrir la pull request. Si aún no está terminada, ábrela como **borrador** (*draft*): así el equipo puede ver por dónde vas sin que nadie la revise todavía.

## Cómo escribir una buena descripción

La descripción es lo primero que lee quien revisa. Una estructura que funciona:

- **Qué cambia:** en una o dos frases.
- **Por qué:** el problema que resuelve o el enlace a la tarea.
- **Cómo probarlo:** los pasos para comprobar que funciona.
- **Capturas:** si cambia algo visual, un antes y un después.

Muchos equipos tienen una plantilla para esto. Si la hay, rellénala entera.

## Mejor PR pequeñas

Una PR de 50 líneas se revisa en diez minutos y con atención. Una de 2.000 se revisa por encima o se queda días esperando. Si tu tarea es grande, divídela en varias PR que se puedan revisar por separado.

## Cuando te revisan el código

Recibir comentarios en tu primera PR puede doler un poco, pero es lo normal: le pasa a todo el mundo, también a las personas senior. **Comentan el código, no a ti.**

- **Lee todos los comentarios** antes de cambiar nada.
- **Si no entiendes algo, pregunta.** «¿Te refieres a hacerlo así?» es una respuesta perfecta.
- **Si no estás de acuerdo, explícalo con argumentos**, sin ponerte a la defensiva. A veces quien revisa no tenía todo el contexto.
- **Aplica los cambios en nuevos commits** y súbelos a la misma rama: la PR se actualiza sola.
- **Responde a cada comentario** («Hecho», «Cambiado en el último commit») para que se vea qué está resuelto.

Para aplicar un cambio que te han pedido, basta con otro commit en la misma rama:

```
$ git add src/Formulario.jsx
$ git commit -m "Usa el estado de envío del hook en lugar de uno propio"
$ git push
```

## Cuando te toca revisar a ti

Aunque seas junior, te pedirán revisar código. No hace falta que sepas más que quien lo escribió:

- **Pregunta lo que no entiendas:** si a ti no te queda claro, probablemente a otra persona tampoco.
- **Concreta tus comentarios:** «Este nombre podría ser `isSending`» ayuda más que «esto no me gusta».
- **Separa lo importante de lo opcional:** muchos equipos marcan las sugerencias menores con `nit:`.
- **Reconoce lo que está bien.** Un «buena idea separar esto» también cuenta.

## Si tu rama se queda atrás

Mientras esperas la revisión, otras personas suben cambios a `main`. Si GitHub avisa de conflictos, trae lo último de `main` a tu rama:

```
$ git switch arreglar-boton-enviar
$ git pull origin main
```

Si hay conflictos, Git marca en los archivos las dos versiones. Elige cómo debe quedar, borra las marcas y termina con un commit. Si no lo tienes claro, pide ayuda: resolver conflictos con alguien al lado es la mejor forma de aprender.

## Después de aprobarla

Cuando la PR tiene la aprobación y las comprobaciones automáticas en verde, se fusiona (*merge*) en `main`. Según el equipo, lo hace quien la abrió o quien la revisó. Después, borra la rama y vuelve a `main` actualizado para la siguiente tarea:

```
$ git switch main
$ git pull
$ git branch -d arreglar-boton-enviar
```

## En resumen

- **Una rama por tarea**, creada desde `main` actualizado.
- **Commits pequeños** con mensajes que expliquen qué cambia.
- **PR pequeñas** con una descripción clara: qué, por qué y cómo probarlo.
- **Los comentarios son sobre el código**, no sobre ti: pregunta, responde y aplica.
- **Revisar también es aprender**, aunque seas junior.

## Preguntas frecuentes

### ¿Qué diferencia hay entre pull request y merge request?

Ninguna en la práctica: GitHub y Bitbucket lo llaman *pull request* y GitLab lo llama *merge request*. El flujo es el mismo.

### ¿Puedo practicar pull requests antes de tener trabajo?

Sí. Haz PR en tus propios proyectos aunque trabajes sin equipo, colabora con otra persona en un proyecto pequeño o busca proyectos de código abierto con issues marcadas como *good first issue*. Las PR que dejes en GitHub también cuentan para tu portfolio.

### ¿Cuánto tiempo tarda una revisión?

Depende del equipo y del tamaño de la PR: desde unos minutos hasta uno o dos días. Si pasa más tiempo, es normal recordarlo con amabilidad en el canal del equipo.

### ¿Y si rompo algo al fusionar?

Para eso están la revisión y las comprobaciones automáticas. Si aun así algo falla, un cambio fusionado se puede deshacer con otra PR (en GitHub, con el botón *Revert*). Avisar pronto es lo que más valora un equipo.',
        'Pull requests en equip: com treballar amb Git a la teva primera feina tech',
        'Branques, commits, pull requests i revisió de codi explicats per a perfils júnior: com obrir una bona PR, respondre als comentaris i revisar el codi del teu equip.',
        'Als tutorials sols treballar sense equip, directament a `main`. A la primera feina tech és diferent: ningú puja canvis a `main` sense que una altra persona els revisi. L''eina per fer-ho és la *pull request* (a GitLab, *merge request*), i saber-la fer servir bé és de les primeres coses que es noten quan entres en un equip.

Si encara no et manegues amb `git add`, `git commit` i `git push`, comença per la píndola de [Git i GitHub per a principiants](/guias/git-y-github-para-principiantes) i torna després.

## Què és una pull request

Una pull request (PR) és una petició per incorporar els canvis de la teva branca a la branca principal. No és només un tràmit: és el lloc on l''equip veu què has canviat, ho comenta i decideix si està llest.

Serveix per a tres coses:

- **Detectar errors** abans que arribin a producció.
- **Compartir coneixement:** qui revisa aprèn la teva part del codi, i tu aprens dels seus comentaris.
- **Deixar història:** d''aquí a un any, la PR explica per què es va fer aquell canvi.

## El flux pas a pas

### 1. Crea una branca per a la teva tasca

Parteix sempre de `main` actualitzat i crea una branca amb un nom que digui què fas:

```
$ git switch main
$ git pull
$ git switch -c arreglar-boto-enviar
```

Una branca per tasca. Si barreges dos canvis a la mateixa branca, la revisió es complica.

### 2. Fes commits petits i amb sentit

```
$ git add src/Formulari.jsx
$ git commit -m "Desactiva el botó Enviar mentre s''envia el formulari"
```

Un bon missatge de commit diu què canvia i, si no és evident, per què. «Arranjaments» o «canvis» no ajuden ningú.

### 3. Puja la branca i obre la pull request

```
$ git push -u origin arreglar-boto-enviar
```

GitHub et mostrarà un botó per obrir la pull request. Si encara no està acabada, obre-la com a **esborrany** (*draft*): així l''equip pot veure per on vas sense que ningú la revisi encara.

## Com escriure una bona descripció

La descripció és el primer que llegeix qui revisa. Una estructura que funciona:

- **Què canvia:** en una o dues frases.
- **Per què:** el problema que resol o l''enllaç a la tasca.
- **Com provar-ho:** els passos per comprovar que funciona.
- **Captures:** si canvia alguna cosa visual, un abans i un després.

Molts equips tenen una plantilla per a això. Si n''hi ha, omple-la sencera.

## Millor PR petites

Una PR de 50 línies es revisa en deu minuts i amb atenció. Una de 2.000 es revisa per sobre o es queda dies esperant. Si la teva tasca és gran, divideix-la en diverses PR que es puguin revisar per separat.

## Quan et revisen el codi

Rebre comentaris a la teva primera PR pot fer una mica de mal, però és el normal: li passa a tothom, també a les persones sènior. **Comenten el codi, no pas a tu.**

- **Llegeix tots els comentaris** abans de canviar res.
- **Si no entens alguna cosa, pregunta.** «Vols dir fer-ho així?» és una resposta perfecta.
- **Si no hi estàs d''acord, explica-ho amb arguments**, sense posar-te a la defensiva. De vegades qui revisa no tenia tot el context.
- **Aplica els canvis en commits nous** i puja''ls a la mateixa branca: la PR s''actualitza sola.
- **Respon a cada comentari** («Fet», «Canviat a l''últim commit») perquè es vegi què està resolt.

Per aplicar un canvi que t''han demanat, n''hi ha prou amb un altre commit a la mateixa branca:

```
$ git add src/Formulari.jsx
$ git commit -m "Fa servir l''estat d''enviament del hook en lloc d''un de propi"
$ git push
```

## Quan et toca revisar a tu

Encara que siguis júnior, et demanaran revisar codi. No cal que en sàpigues més que qui l''ha escrit:

- **Pregunta el que no entenguis:** si a tu no et queda clar, probablement a una altra persona tampoc.
- **Concreta els comentaris:** «Aquest nom podria ser `isSending`» ajuda més que «això no m''agrada».
- **Separa l''important de l''opcional:** molts equips marquen els suggeriments menors amb `nit:`.
- **Reconeix el que està bé.** Un «bona idea separar això» també compta.

## Si la teva branca es queda enrere

Mentre esperes la revisió, altres persones pugen canvis a `main`. Si GitHub avisa de conflictes, porta l''últim de `main` a la teva branca:

```
$ git switch arreglar-boto-enviar
$ git pull origin main
```

Si hi ha conflictes, Git marca als fitxers les dues versions. Tria com ha de quedar, esborra les marques i acaba amb un commit. Si no ho tens clar, demana ajuda: resoldre conflictes amb algú al costat és la millor manera d''aprendre.

## Després d''aprovar-la

Quan la PR té l''aprovació i les comprovacions automàtiques en verd, es fusiona (*merge*) a `main`. Segons l''equip, ho fa qui la va obrir o qui la va revisar. Després, esborra la branca i torna a `main` actualitzat per a la tasca següent:

```
$ git switch main
$ git pull
$ git branch -d arreglar-boto-enviar
```

## En resum

- **Una branca per tasca**, creada des de `main` actualitzat.
- **Commits petits** amb missatges que expliquin què canvia.
- **PR petites** amb una descripció clara: què, per què i com provar-ho.
- **Els comentaris són sobre el codi**, no sobre tu: pregunta, respon i aplica.
- **Revisar també és aprendre**, encara que siguis júnior.

## Preguntes freqüents

### Quina diferència hi ha entre pull request i merge request?

Cap a la pràctica: GitHub i Bitbucket en diuen *pull request* i GitLab en diu *merge request*. El flux és el mateix.

### Puc practicar pull requests abans de tenir feina?

Sí. Fes PR als teus propis projectes encara que treballis sense equip, col·labora amb una altra persona en un projecte petit o busca projectes de codi obert amb issues marcades com a *good first issue*. Les PR que deixis a GitHub també compten per al teu portfolio.

### Quant de temps triga una revisió?

Depèn de l''equip i de la mida de la PR: des d''uns minuts fins a un o dos dies. Si passa més temps, és normal recordar-ho amb amabilitat al canal de l''equip.

### I si trenco alguna cosa en fusionar?

Per això hi ha la revisió i les comprovacions automàtiques. Si tot i així alguna cosa falla, un canvi fusionat es pot desfer amb una altra PR (a GitHub, amb el botó *Revert*). Avisar aviat és el que més valora un equip.',
        'Pull requests in a team: how to work with Git in your first tech job',
        'Branches, commits, pull requests and code review explained for junior developers: how to open a good PR, respond to comments and review your team''s code.',
        'In tutorials you usually work without a team, straight on `main`. In your first tech job it is different: nobody pushes changes to `main` without someone else reviewing them. The tool for that is the *pull request* (on GitLab, *merge request*), and using it well is one of the first things people notice when you join a team.

If you are not yet comfortable with `git add`, `git commit` and `git push`, start with the [Git and GitHub for beginners](/guias/git-y-github-para-principiantes) guide and come back afterwards.

## What a pull request is

A pull request (PR) is a request to bring the changes from your branch into the main branch. It is not just paperwork: it is where the team sees what you changed, comments on it and decides whether it is ready.

It is useful for three things:

- **Catching mistakes** before they reach production.
- **Sharing knowledge:** the reviewer learns your part of the code, and you learn from their comments.
- **Keeping a history:** a year from now, the PR explains why that change was made.

## The workflow step by step

### 1. Create a branch for your task

Always start from an up-to-date `main` and create a branch whose name says what you are doing:

```
$ git switch main
$ git pull
$ git switch -c fix-send-button
```

One branch per task. If you mix two changes in the same branch, the review gets harder.

### 2. Make small, meaningful commits

```
$ git add src/Form.jsx
$ git commit -m "Disable the Send button while the form is being sent"
```

A good commit message says what changes and, if it is not obvious, why. "Fixes" or "changes" don''t help anyone.

### 3. Push the branch and open the pull request

```
$ git push -u origin fix-send-button
```

GitHub will show you a button to open the pull request. If it is not finished yet, open it as a **draft**: the team can see how you are getting on without anyone reviewing it yet.

## How to write a good description

The description is the first thing the reviewer reads. A structure that works:

- **What changes:** in one or two sentences.
- **Why:** the problem it solves or a link to the task.
- **How to test it:** the steps to check that it works.
- **Screenshots:** if something visual changes, a before and after.

Many teams have a template for this. If there is one, fill it in completely.

## Small PRs are better

A 50-line PR gets reviewed in ten minutes, carefully. A 2,000-line one gets skimmed or sits waiting for days. If your task is big, split it into several PRs that can be reviewed separately.

## When your code gets reviewed

Getting comments on your first PR can sting a little, but it is normal: it happens to everyone, senior people included. **They are commenting on the code, not on you.**

- **Read all the comments** before changing anything.
- **If you don''t understand something, ask.** "Do you mean doing it like this?" is a perfect reply.
- **If you disagree, explain why**, without getting defensive. Sometimes the reviewer didn''t have the full context.
- **Apply the changes in new commits** and push them to the same branch: the PR updates itself.
- **Reply to each comment** ("Done", "Changed in the last commit") so it is clear what has been resolved.

To apply a change you have been asked for, another commit on the same branch is all it takes:

```
$ git add src/Form.jsx
$ git commit -m "Use the hook''s sending state instead of a separate one"
$ git push
```

## When it is your turn to review

Even as a junior, you will be asked to review code. You don''t need to know more than the person who wrote it:

- **Ask about anything you don''t understand:** if it isn''t clear to you, it probably isn''t clear to someone else either.
- **Be specific:** "This name could be `isSending`" helps more than "I don''t like this".
- **Separate what matters from what is optional:** many teams mark minor suggestions with `nit:`.
- **Point out what is good.** A "nice idea to split this out" counts too.

## If your branch falls behind

While you wait for the review, other people push changes to `main`. If GitHub warns about conflicts, bring the latest `main` into your branch:

```
$ git switch fix-send-button
$ git pull origin main
```

If there are conflicts, Git marks both versions in the files. Choose how it should end up, delete the markers and finish with a commit. If you are not sure, ask for help: resolving conflicts with someone next to you is the best way to learn.

## Once it is approved

When the PR has an approval and the automatic checks are green, it is merged into `main`. Depending on the team, the person who opened it or the reviewer does this. Then delete the branch and go back to an up-to-date `main` for your next task:

```
$ git switch main
$ git pull
$ git branch -d fix-send-button
```

## In short

- **One branch per task**, created from an up-to-date `main`.
- **Small commits** with messages that explain what changes.
- **Small PRs** with a clear description: what, why and how to test it.
- **Comments are about the code**, not about you: ask, reply and apply.
- **Reviewing is learning too**, even as a junior.

## Frequently asked questions

### What is the difference between a pull request and a merge request?

None in practice: GitHub and Bitbucket call it a *pull request* and GitLab calls it a *merge request*. The workflow is the same.

### Can I practise pull requests before I have a job?

Yes. Open PRs on your own projects even if you work without a team, collaborate with someone on a small project or look for open source projects with issues labelled *good first issue*. The PRs you leave on GitHub also count towards your portfolio.

### How long does a review take?

It depends on the team and the size of the PR: from a few minutes to a day or two. If it takes longer, it is normal to send a friendly reminder in the team channel.

### What if I break something when merging?

That is what the review and the automatic checks are for. If something still goes wrong, a merged change can be undone with another PR (on GitHub, with the *Revert* button). Speaking up early is what a team values most.',
        'Pull request, Git, GitHub, Revisión de código, Ramas, Commits, Trabajo en equipo, Primer empleo, Junior, Bootcamp',
        'Pull request, Git, GitHub, Revisió de codi, Branques, Commits, Treball en equip, Primera feina, Júnior, Bootcamp',
        'Pull request, Git, GitHub, Code review, Branches, Commits, Teamwork, First job, Junior, Bootcamp',
        true, current_timestamp, current_timestamp, current_timestamp);
