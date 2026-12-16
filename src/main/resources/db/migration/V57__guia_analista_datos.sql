insert into guides (slug, category, title, description, content, title_ca, description_ca, content_ca,
                    title_en, description_en, content_en, keywords, keywords_ca, keywords_en,
                    published, published_at, created_at, updated_at)
values ('analista-de-datos-junior',
        'EMPLEO',
        'Analista de datos junior: qué hace, qué aprender y cómo conseguir tu primer empleo',
        'Qué hace una persona analista de datos, qué herramientas piden las ofertas junior (SQL, Excel, Power BI, Python), cómo crear un proyecto de portfolio y preparar la entrevista.',
        'Las empresas guardan datos de todo: ventas, visitas a la web, pedidos, incidencias... Pero los datos por sí mismos no dicen nada. El trabajo de una persona **analista de datos** es convertirlos en respuestas que ayuden a decidir: qué producto se vende más, por qué bajan las altas o dónde se pierde dinero. Es una de las puertas de entrada más accesibles al sector tech, también si vienes de otra profesión.

## Qué hace una persona analista de datos

Un día normal se parece más a resolver preguntas que a programar:

1. **Recibe una pregunta del negocio:** «¿Por qué han bajado las ventas este mes?».
2. **Busca y extrae los datos** necesarios, casi siempre con SQL.
3. **Los limpia:** quita duplicados, completa huecos y une formatos distintos de fechas o nombres.
4. **Los analiza:** compara periodos, agrupa por categorías y busca qué ha cambiado.
5. **Lo cuenta:** con un gráfico, un informe o un dashboard que cualquier persona del equipo entienda.

El último paso es tan importante como los demás: un buen análisis que nadie entiende no sirve para decidir nada.

## Análisis, ciencia o ingeniería de datos

Son perfiles que se confunden a menudo:

- **Análisis de datos:** responde preguntas sobre lo que ha pasado y por qué. Herramientas: SQL, Excel, Power BI o Tableau y algo de Python. Es el perfil con más ofertas junior.
- **Ciencia de datos:** crea modelos que predicen o clasifican (por ejemplo, qué clientes se darán de baja). Pide más estadística y machine learning.
- **Ingeniería de datos:** construye y mantiene las tuberías que mueven y guardan los datos. Es más cercana al backend.

Si estás empezando, el análisis es el camino más directo, y desde ahí puedes moverte a los otros dos.

## Las herramientas que piden las ofertas junior

- **SQL:** la más importante y la que más aparece. Empieza por la píldora de [SQL desde cero](/guias/sql-para-principiantes).
- **Excel o Google Sheets:** tablas dinámicas, `BUSCARX`, filtros y gráficos. Se usa en casi todas las empresas, aunque no lo digan.
- **Una herramienta de visualización:** Power BI, Tableau o Looker Studio, para crear dashboards. Con dominar una es suficiente.
- **Python con pandas:** para limpiar y analizar datos que no caben cómodamente en una hoja de cálculo. Cada vez se pide más, pero en muchas ofertas junior es un plus.
- **Estadística básica:** media, mediana, porcentajes, variación y saber cuándo una diferencia es casualidad y cuándo no.

Y lo que no sale en la lista pero se nota en la entrevista: **curiosidad**, saber hacer buenas preguntas y explicar las conclusiones con palabras sencillas.

## Tu primer proyecto para el portfolio

Lo que más ayuda a conseguir entrevistas es un proyecto que demuestre todo el proceso. Una forma de hacerlo:

1. **Elige un conjunto de datos público** que te interese: portales de datos abiertos de tu ciudad o tu país, o Kaggle.
2. **Plantea dos o tres preguntas concretas**, por ejemplo: «¿En qué barrios han subido más los alquileres?» o «¿A qué horas hay más incidencias de tráfico?».
3. **Limpia los datos** y explica qué has cambiado y por qué.
4. **Respóndelas** con SQL, Excel o Python, y crea un dashboard con los gráficos clave.
5. **Cuenta las conclusiones** en un README claro: la pregunta, los datos, el proceso y lo que has descubierto. Te ayuda la píldora sobre [cómo escribir un buen README](/guias/como-escribir-un-buen-readme).

Un proyecto pequeño, bien explicado y con conclusiones claras vale más que uno enorme sin contexto. Súmalo a tu [portfolio](/guias/portfolio-que-consigue-entrevistas).

## Cómo es la entrevista

En los procesos junior suele haber:

- **Una prueba de SQL:** consultas con `WHERE`, `GROUP BY` y `JOIN`, a veces en directo.
- **Un caso práctico:** te dan unos datos y una pregunta, y tienes que analizarlos y presentar lo que encuentras.
- **Preguntas sobre tu proyecto:** por qué elegiste esos datos, qué problemas tuviste al limpiarlos y qué harías diferente.

Practica explicando tus análisis en voz alta, como si se los contaras a alguien que no sabe de datos. Para el resto del proceso, tienes la píldora de [la primera entrevista técnica](/guias/como-preparar-tu-primera-entrevista-tecnica).

## En resumen

- **Analizar datos es convertirlos en respuestas** que ayudan a decidir.
- **El análisis es la puerta de entrada** más directa al mundo de los datos.
- **SQL primero**, después Excel y una herramienta de visualización; Python, como siguiente paso.
- **Un proyecto completo y bien explicado** es tu mejor carta en el portfolio.
- **Saber contar las conclusiones** es tan importante como saber obtenerlas.

## Preguntas frecuentes

### ¿Necesito una carrera de matemáticas o estadística para ser analista de datos?

No. Muchas personas llegan desde otras profesiones o desde un bootcamp. Necesitas estadística básica, que se aprende con práctica, y sobre todo saber manejar los datos y explicar lo que encuentras.

### ¿Qué aprendo primero, SQL o Python?

SQL. Es lo que más piden las ofertas junior y lo usarás desde el primer día para sacar los datos. Python con pandas es el siguiente paso, cuando ya te manejes con consultas.

### ¿Power BI o Tableau?

Mira qué piden las ofertas de tu zona: en muchas empresas de España se usa mucho Power BI. Lo importante es dominar una; los conceptos se trasladan de una herramienta a otra.

### ¿Puedo trabajar en datos si vengo de otro sector?

Sí, y es una ventaja. Conocer un sector (comercio, salud, logística, marketing...) te ayuda a hacer mejores preguntas a los datos. Busca proyectos y conjuntos de datos relacionados con lo que ya conoces.',
        'Analista de dades junior: què fa, què aprendre i com aconseguir la primera feina',
        'Què fa una persona analista de dades, quines eines demanen les ofertes junior (SQL, Excel, Power BI, Python), com crear un projecte de portfolio i preparar lentrevista.',
        'Les empreses desen dades de tot: vendes, visites al web, comandes, incidències... Però les dades per si mateixes no diuen res. La feina d''una persona **analista de dades** és convertir-les en respostes que ajudin a decidir: quin producte es ven més, per què baixen les altes o on es perden diners. És una de les portes d''entrada més accessibles al sector tech, també si véns d''una altra professió.

## Què fa una persona analista de dades

Un dia normal s''assembla més a resoldre preguntes que a programar:

1. **Rep una pregunta del negoci:** «Per què han baixat les vendes aquest mes?».
2. **Cerca i extreu les dades** necessàries, gairebé sempre amb SQL.
3. **Les neteja:** treu duplicats, completa buits i unifica formats diferents de dates o noms.
4. **Les analitza:** compara períodes, agrupa per categories i busca què ha canviat.
5. **Ho explica:** amb un gràfic, un informe o un dashboard que qualsevol persona de l''equip entengui.

L''últim pas és tan important com els altres: una bona anàlisi que ningú entén no serveix per decidir res.

## Anàlisi, ciència o enginyeria de dades

Són perfils que es confonen sovint:

- **Anàlisi de dades:** respon preguntes sobre el que ha passat i per què. Eines: SQL, Excel, Power BI o Tableau i una mica de Python. És el perfil amb més ofertes junior.
- **Ciència de dades:** crea models que prediuen o classifiquen (per exemple, quins clients es donaran de baixa). Demana més estadística i machine learning.
- **Enginyeria de dades:** construeix i manté els processos que mouen i desen les dades. És més propera al backend.

Si estàs començant, l''anàlisi és el camí més directe, i des d''allà pots moure''t als altres dos.

## Les eines que demanen les ofertes junior

- **SQL:** la més important i la que més apareix. Comença per la píndola de [SQL des de zero](/guias/sql-para-principiantes).
- **Excel o Google Sheets:** taules dinàmiques, `BUSCARX`, filtres i gràfics. Es fa servir a gairebé totes les empreses, encara que no ho diguin.
- **Una eina de visualització:** Power BI, Tableau o Looker Studio, per crear dashboards. N''hi ha prou de dominar-ne una.
- **Python amb pandas:** per netejar i analitzar dades que no caben còmodament en un full de càlcul. Cada cop es demana més, però en moltes ofertes junior és un plus.
- **Estadística bàsica:** mitjana, mediana, percentatges, variació i saber quan una diferència és casualitat i quan no.

I el que no surt a la llista però es nota a l''entrevista: **curiositat**, saber fer bones preguntes i explicar les conclusions amb paraules senzilles.

## El teu primer projecte per al portfolio

El que més ajuda a aconseguir entrevistes és un projecte que demostri tot el procés. Una manera de fer-ho:

1. **Tria un conjunt de dades públic** que t''interessi: portals de dades obertes de la teva ciutat o del teu país, o Kaggle.
2. **Planteja dues o tres preguntes concretes**, per exemple: «En quins barris han pujat més els lloguers?» o «A quines hores hi ha més incidències de trànsit?».
3. **Neteja les dades** i explica què has canviat i per què.
4. **Respon-les** amb SQL, Excel o Python, i crea un dashboard amb els gràfics clau.
5. **Explica les conclusions** en un README clar: la pregunta, les dades, el procés i el que has descobert. T''hi ajuda la píndola sobre [com escriure un bon README](/guias/como-escribir-un-buen-readme).

Un projecte petit, ben explicat i amb conclusions clares val més que un d''enorme sense context. Afegeix-lo al teu [portfolio](/guias/portfolio-que-consigue-entrevistas).

## Com és l''entrevista

En els processos junior sol haver-hi:

- **Una prova de SQL:** consultes amb `WHERE`, `GROUP BY` i `JOIN`, de vegades en directe.
- **Un cas pràctic:** et donen unes dades i una pregunta, i les has d''analitzar i presentar el que trobes.
- **Preguntes sobre el teu projecte:** per què vas triar aquestes dades, quins problemes vas tenir en netejar-les i què faries diferent.

Practica explicant les teves anàlisis en veu alta, com si les expliquessis a algú que no sap de dades. Per a la resta del procés, tens la píndola de [la primera entrevista tècnica](/guias/como-preparar-tu-primera-entrevista-tecnica).

## En resum

- **Analitzar dades és convertir-les en respostes** que ajuden a decidir.
- **L''anàlisi és la porta d''entrada** més directa al món de les dades.
- **Primer SQL**, després Excel i una eina de visualització; Python, com a pas següent.
- **Un projecte complet i ben explicat** és la teva millor carta al portfolio.
- **Saber explicar les conclusions** és tan important com saber obtenir-les.

## Preguntes freqüents

### Necessito una carrera de matemàtiques o estadística per ser analista de dades?

No. Moltes persones hi arriben des d''altres professions o des d''un bootcamp. Necessites estadística bàsica, que s''aprèn amb pràctica, i sobretot saber manejar les dades i explicar el que trobes.

### Què aprenc primer, SQL o Python?

SQL. És el que més demanen les ofertes junior i el faràs servir des del primer dia per treure les dades. Python amb pandas és el pas següent, quan ja et moguis bé amb les consultes.

### Power BI o Tableau?

Mira què demanen les ofertes de la teva zona: a moltes empreses d''Espanya es fa servir molt Power BI. L''important és dominar-ne una; els conceptes es traslladen d''una eina a una altra.

### Puc treballar en dades si vinc d''un altre sector?

Sí, i és un avantatge. Conèixer un sector (comerç, salut, logística, màrqueting...) t''ajuda a fer millors preguntes a les dades. Busca projectes i conjunts de dades relacionats amb el que ja coneixes.',
        'Junior data analyst: what the job is, what to learn and how to land your first role',
        'What a data analyst does, the tools junior job offers ask for (SQL, Excel, Power BI, Python), how to build a portfolio project and prepare for the interview.',
        'Companies store data about everything: sales, website visits, orders, support tickets... But data on its own says nothing. The job of a **data analyst** is to turn it into answers that help people decide: which product sells best, why sign-ups are dropping or where money is being lost. It is one of the most accessible ways into tech, including if you come from another profession.

## What a data analyst does

A normal day looks more like answering questions than writing code:

1. **Gets a business question:** "Why did sales drop this month?".
2. **Finds and extracts the data** needed, almost always with SQL.
3. **Cleans it:** removes duplicates, fills gaps and unifies different date or name formats.
4. **Analyses it:** compares periods, groups by category and looks for what has changed.
5. **Tells the story:** with a chart, a report or a dashboard that anyone on the team can understand.

The last step matters as much as the others: a great analysis nobody understands doesn''t help anyone decide anything.

## Data analysis, data science or data engineering

These roles are often confused:

- **Data analysis:** answers questions about what happened and why. Tools: SQL, Excel, Power BI or Tableau and some Python. It is the role with the most junior openings.
- **Data science:** builds models that predict or classify (for example, which customers will cancel). It requires more statistics and machine learning.
- **Data engineering:** builds and maintains the pipelines that move and store data. It is closer to backend work.

If you are starting out, analysis is the most direct path, and from there you can move into the other two.

## The tools junior job offers ask for

- **SQL:** the most important one and the one that appears most. Start with the guide [SQL from scratch](/guias/sql-para-principiantes).
- **Excel or Google Sheets:** pivot tables, `XLOOKUP`, filters and charts. Almost every company uses them, even if the offer doesn''t say so.
- **A visualisation tool:** Power BI, Tableau or Looker Studio, to build dashboards. Mastering one is enough.
- **Python with pandas:** to clean and analyse data that doesn''t fit comfortably in a spreadsheet. It is asked for more and more, but in many junior offers it is a bonus.
- **Basic statistics:** mean, median, percentages, variation and knowing when a difference is chance and when it isn''t.

And what isn''t on the list but shows in the interview: **curiosity**, asking good questions and explaining conclusions in plain words.

## Your first portfolio project

What helps most to land interviews is a project that shows the whole process. One way to do it:

1. **Pick a public dataset** that interests you: open data portals from your city or country, or Kaggle.
2. **Ask two or three specific questions**, for example: "Which neighbourhoods have seen the biggest rent increases?" or "At what times are there more traffic incidents?".
3. **Clean the data** and explain what you changed and why.
4. **Answer them** with SQL, Excel or Python, and build a dashboard with the key charts.
5. **Share your conclusions** in a clear README: the question, the data, the process and what you found. The guide on [how to write a good README](/guias/como-escribir-un-buen-readme) will help.

A small project, well explained and with clear conclusions, is worth more than a huge one with no context. Add it to your [portfolio](/guias/portfolio-que-consigue-entrevistas).

## What the interview looks like

Junior hiring processes usually include:

- **A SQL test:** queries with `WHERE`, `GROUP BY` and `JOIN`, sometimes live.
- **A case study:** you get some data and a question, and you have to analyse it and present what you find.
- **Questions about your project:** why you chose that data, what problems you had cleaning it and what you would do differently.

Practise explaining your analyses out loud, as if to someone who knows nothing about data. For the rest of the process, see the guide on [your first technical interview](/guias/como-preparar-tu-primera-entrevista-tecnica).

## In short

- **Analysing data means turning it into answers** that help people decide.
- **Analysis is the most direct way** into the world of data.
- **SQL first**, then Excel and a visualisation tool; Python as the next step.
- **A complete, well-explained project** is your best card in your portfolio.
- **Explaining your conclusions** matters as much as reaching them.

## Frequently asked questions

### Do I need a maths or statistics degree to be a data analyst?

No. Many people come from other professions or from a bootcamp. You need basic statistics, which you learn by practising, and above all the ability to handle data and explain what you find.

### What should I learn first, SQL or Python?

SQL. It is what junior offers ask for most, and you will use it from day one to get the data. Python with pandas is the next step, once you are comfortable with queries.

### Power BI or Tableau?

Check what offers in your area ask for: many companies in Spain use Power BI a lot. What matters is mastering one; the concepts carry over from one tool to another.

### Can I work in data if I come from another sector?

Yes, and it is an advantage. Knowing a sector (retail, health, logistics, marketing...) helps you ask better questions of the data. Look for projects and datasets related to what you already know.',
        'analista de datos junior, primer empleo tech, análisis de datos, SQL, Power BI, Excel, pandas, portfolio de datos, bootcamp de datos',
        'analista de dades junior, primera feina tech, anàlisi de dades, SQL, Power BI, Excel, pandas, portfolio de dades, bootcamp de dades',
        'junior data analyst, first tech job, data analysis, SQL, Power BI, Excel, pandas, data portfolio, data bootcamp',
        true, current_timestamp, current_timestamp, current_timestamp);
