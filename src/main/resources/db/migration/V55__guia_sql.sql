insert into guides (slug, category, title, description, content, title_ca, description_ca, content_ca,
                    title_en, description_en, content_en, keywords, keywords_ca, keywords_en,
                    published, published_at, created_at, updated_at)
values ('sql-para-principiantes',
        'HERRAMIENTAS',
        'SQL para principiantes: tus primeras consultas paso a paso',
        'Aprende SQL desde cero con ejemplos de ofertas de empleo: SELECT, WHERE, ORDER BY, GROUP BY y JOIN explicados para perfiles junior que preparan su primer empleo tech.',
        'Casi todas las aplicaciones guardan sus datos en una base de datos, y la forma más extendida de hablar con ella es **SQL**. Aparece en ofertas de backend, de análisis de datos, de QA y hasta de frontend. La buena noticia: con cinco o seis instrucciones ya puedes responder a muchísimas preguntas.

En esta píldora vas a escribir tus primeras consultas con un ejemplo cercano: una pequeña base de datos de ofertas de empleo.

## Qué es SQL

SQL (*Structured Query Language*) es el lenguaje para consultar y modificar datos en bases de datos **relacionales**, como PostgreSQL, MySQL o SQLite. En ellas los datos se guardan en **tablas**: cada fila es un registro (una oferta) y cada columna, un dato de ese registro (el título, el salario...).

SQL se lee casi como una frase en inglés: «selecciona el título de las ofertas donde la modalidad sea remoto».

## Nuestros datos de ejemplo

Dos tablas: `empresas` y `ofertas`. Cada oferta guarda en `empresa_id` el número de la empresa que la publica.

```sql
CREATE TABLE empresas (
  id INTEGER PRIMARY KEY,
  nombre TEXT NOT NULL,
  ciudad TEXT NOT NULL
);

CREATE TABLE ofertas (
  id INTEGER PRIMARY KEY,
  titulo TEXT NOT NULL,
  empresa_id INTEGER REFERENCES empresas(id),
  modalidad TEXT NOT NULL,
  salario INTEGER
);

INSERT INTO empresas VALUES
  (1, ''Nubeteca'', ''Madrid''),
  (2, ''Datalia'', ''Barcelona''),
  (3, ''Pixelandia'', ''Valencia'');

INSERT INTO ofertas VALUES
  (1, ''Desarrollo frontend junior'', 1, ''remoto'', 24000),
  (2, ''Analista de datos junior'', 2, ''híbrido'', 26000),
  (3, ''Desarrollo backend junior'', 1, ''presencial'', 25000),
  (4, ''QA tester en prácticas'', 3, ''remoto'', 18000);
```

Puedes copiarlo y ejecutarlo para practicar (al final te contamos dónde).

## SELECT: elige qué columnas ver

```sql
SELECT titulo, salario FROM ofertas;
```

Devuelve el título y el salario de todas las ofertas. Con `SELECT *` ves todas las columnas, útil para explorar; en código real es mejor pedir solo las que necesitas.

## WHERE: filtra las filas

```sql
SELECT titulo, salario
FROM ofertas
WHERE modalidad = ''remoto'';
```

```resultado
titulo                      salario
--------------------------  -------
Desarrollo frontend junior  24000
QA tester en prácticas      18000
```

Puedes combinar condiciones con `AND` y `OR`, y comparar con `>`, `<`, `>=` o `<>` (distinto de):

```sql
SELECT titulo
FROM ofertas
WHERE salario >= 24000 AND modalidad <> ''presencial'';
```

Los textos van entre comillas simples; los números, sin comillas.

## ORDER BY y LIMIT: ordena y quédate con unas pocas

```sql
SELECT titulo, salario
FROM ofertas
ORDER BY salario DESC
LIMIT 2;
```

```resultado
titulo                      salario
--------------------------  -------
Analista de datos junior    26000
Desarrollo backend junior   25000
```

`DESC` ordena de mayor a menor; `ASC` (o nada), de menor a mayor.

## COUNT y GROUP BY: cuenta por grupos

¿Cuántas ofertas hay de cada modalidad?

```sql
SELECT modalidad, COUNT(*) AS total
FROM ofertas
GROUP BY modalidad
ORDER BY modalidad;
```

```resultado
modalidad   total
----------  -----
híbrido     1
presencial  1
remoto      2
```

Además de `COUNT`, tienes `SUM`, `AVG`, `MIN` y `MAX`. `AS` le da un nombre a la columna del resultado.

## JOIN: junta dos tablas

La oferta solo guarda el número de la empresa. Para ver su nombre y su ciudad, une las dos tablas por la columna que comparten:

```sql
SELECT ofertas.titulo, empresas.nombre, empresas.ciudad
FROM ofertas
JOIN empresas ON ofertas.empresa_id = empresas.id;
```

```resultado
titulo                      nombre      ciudad
--------------------------  ----------  ---------
Desarrollo frontend junior  Nubeteca    Madrid
Analista de datos junior    Datalia     Barcelona
Desarrollo backend junior   Nubeteca    Madrid
QA tester en prácticas      Pixelandia  Valencia
```

Este `JOIN` (o `INNER JOIN`) solo devuelve las filas que tienen pareja en las dos tablas. Si quieres todas las ofertas aunque no tengan empresa, usa `LEFT JOIN`.

## Regla de seguridad: cuidado con UPDATE y DELETE

`SELECT` solo lee. `UPDATE` y `DELETE` **cambian o borran datos**, y sin `WHERE` afectan a **todas las filas**:

```sql
DELETE FROM ofertas WHERE id = 4;
```

Antes de un `UPDATE` o un `DELETE`, ejecuta un `SELECT` con el mismo `WHERE` para ver qué filas vas a tocar. Y nunca practiques en la base de datos de producción.

## Cómo practicar

1. Instala **SQLite**, la base de datos más sencilla: es un solo archivo y no necesita servidor. Si prefieres algo visual, **DB Browser for SQLite** es gratuito.
2. Crea las tablas de ejemplo con el código de arriba.
3. Responde con consultas: ¿qué ofertas son de Madrid? ¿Cuál es el salario medio? ¿Qué empresa tiene más ofertas?

```
$ sqlite3 empleo.db
```

Dentro de `sqlite3`, cada consulta termina en punto y coma, y `.quit` te saca.

## En resumen

- **`SELECT ... FROM`:** qué columnas y de qué tabla.
- **`WHERE`:** qué filas, con `AND`, `OR` y comparaciones.
- **`ORDER BY` y `LIMIT`:** en qué orden y cuántas.
- **`COUNT` y `GROUP BY`:** cuentas y totales por grupos.
- **`JOIN`:** une tablas por la columna que comparten.
- **Antes de borrar o cambiar:** mira primero con un `SELECT`.

## Preguntas frecuentes

### ¿SQL es un lenguaje de programación?

Es un lenguaje para consultar datos, no para hacer aplicaciones completas. Por eso se usa junto a otros: tu backend en Java, Python o JavaScript envía consultas SQL a la base de datos.

### ¿Qué base de datos aprendo primero: MySQL, PostgreSQL o SQLite?

Para empezar, SQLite: no hay que instalar ningún servidor. Lo que aprendas sirve casi igual en PostgreSQL y MySQL, que son las más pedidas en las ofertas. Las diferencias entre ellas son detalles que irás viendo.

### ¿Hay que escribir las palabras clave en mayúsculas?

No es obligatorio: `select` funciona igual que `SELECT`. Se escriben en mayúsculas por costumbre, porque así se distinguen mejor de los nombres de tablas y columnas.

### ¿Me lo van a preguntar en la entrevista técnica?

En puestos de backend y de datos, es muy probable: suelen pedir una consulta con `WHERE`, `GROUP BY` o `JOIN`. Practica explicando en voz alta qué hace cada parte de la consulta.',
        'SQL per a principiants: les teves primeres consultes pas a pas',
        'Aprèn SQL des de zero amb exemples d''ofertes de feina: SELECT, WHERE, ORDER BY, GROUP BY i JOIN explicats per a perfils júnior que preparen la primera feina tech.',
        'Gairebé totes les aplicacions desen les dades en una base de dades, i la manera més estesa de parlar-hi és **SQL**. Surt a ofertes de backend, d''anàlisi de dades, de QA i fins i tot de frontend. La bona notícia: amb cinc o sis instruccions ja pots respondre moltíssimes preguntes.

En aquesta píndola escriuràs les teves primeres consultes amb un exemple proper: una petita base de dades d''ofertes de feina.

## Què és SQL

SQL (*Structured Query Language*) és el llenguatge per consultar i modificar dades en bases de dades **relacionals**, com PostgreSQL, MySQL o SQLite. S''hi desen les dades en **taules**: cada fila és un registre (una oferta) i cada columna, una dada d''aquest registre (el títol, el salari...).

SQL es llegeix gairebé com una frase en anglès: «selecciona el títol de les ofertes on la modalitat sigui remot».

## Les nostres dades d''exemple

Dues taules: `empreses` i `ofertes`. Cada oferta desa a `empresa_id` el número de l''empresa que la publica.

```sql
CREATE TABLE empreses (
  id INTEGER PRIMARY KEY,
  nom TEXT NOT NULL,
  ciutat TEXT NOT NULL
);

CREATE TABLE ofertes (
  id INTEGER PRIMARY KEY,
  titol TEXT NOT NULL,
  empresa_id INTEGER REFERENCES empreses(id),
  modalitat TEXT NOT NULL,
  salari INTEGER
);

INSERT INTO empreses VALUES
  (1, ''Nubeteca'', ''Madrid''),
  (2, ''Datalia'', ''Barcelona''),
  (3, ''Pixelandia'', ''València'');

INSERT INTO ofertes VALUES
  (1, ''Desenvolupament frontend júnior'', 1, ''remot'', 24000),
  (2, ''Analista de dades júnior'', 2, ''híbrid'', 26000),
  (3, ''Desenvolupament backend júnior'', 1, ''presencial'', 25000),
  (4, ''QA tester en pràctiques'', 3, ''remot'', 18000);
```

Pots copiar-ho i executar-ho per practicar (al final t''expliquem on).

## SELECT: tria quines columnes vols veure

```sql
SELECT titol, salari FROM ofertes;
```

Retorna el títol i el salari de totes les ofertes. Amb `SELECT *` veus totes les columnes, útil per explorar; en codi real és millor demanar només les que necessites.

## WHERE: filtra les files

```sql
SELECT titol, salari
FROM ofertes
WHERE modalitat = ''remot'';
```

```resultat
titol                            salari
-------------------------------  ------
Desenvolupament frontend júnior  24000
QA tester en pràctiques          18000
```

Pots combinar condicions amb `AND` i `OR`, i comparar amb `>`, `<`, `>=` o `<>` (diferent de):

```sql
SELECT titol
FROM ofertes
WHERE salari >= 24000 AND modalitat <> ''presencial'';
```

Els textos van entre cometes simples; els números, sense cometes.

## ORDER BY i LIMIT: ordena i queda''t amb unes quantes

```sql
SELECT titol, salari
FROM ofertes
ORDER BY salari DESC
LIMIT 2;
```

```resultat
titol                            salari
-------------------------------  ------
Analista de dades júnior         26000
Desenvolupament backend júnior   25000
```

`DESC` ordena de més gran a més petit; `ASC` (o res), de més petit a més gran.

## COUNT i GROUP BY: compta per grups

Quantes ofertes hi ha de cada modalitat?

```sql
SELECT modalitat, COUNT(*) AS total
FROM ofertes
GROUP BY modalitat
ORDER BY modalitat;
```

```resultat
modalitat   total
----------  -----
híbrid      1
presencial  1
remot       2
```

A més de `COUNT`, tens `SUM`, `AVG`, `MIN` i `MAX`. `AS` dona un nom a la columna del resultat.

## JOIN: ajunta dues taules

L''oferta només desa el número de l''empresa. Per veure''n el nom i la ciutat, uneix les dues taules per la columna que comparteixen:

```sql
SELECT ofertes.titol, empreses.nom, empreses.ciutat
FROM ofertes
JOIN empreses ON ofertes.empresa_id = empreses.id;
```

```resultat
titol                            nom         ciutat
-------------------------------  ----------  ---------
Desenvolupament frontend júnior  Nubeteca    Madrid
Analista de dades júnior         Datalia     Barcelona
Desenvolupament backend júnior   Nubeteca    Madrid
QA tester en pràctiques          Pixelandia  València
```

Aquest `JOIN` (o `INNER JOIN`) només retorna les files que tenen parella a les dues taules. Si vols totes les ofertes encara que no tinguin empresa, fes servir `LEFT JOIN`.

## Norma de seguretat: compte amb UPDATE i DELETE

`SELECT` només llegeix. `UPDATE` i `DELETE` **canvien o esborren dades**, i sense `WHERE` afecten **totes les files**:

```sql
DELETE FROM ofertes WHERE id = 4;
```

Abans d''un `UPDATE` o un `DELETE`, executa un `SELECT` amb el mateix `WHERE` per veure quines files tocaràs. I no practiquis mai a la base de dades de producció.

## Com practicar

1. Instal·la **SQLite**, la base de dades més senzilla: és un sol fitxer i no necessita servidor. Si prefereixes una cosa visual, **DB Browser for SQLite** és gratuït.
2. Crea les taules d''exemple amb el codi de dalt.
3. Respon amb consultes: quines ofertes són de Madrid? Quin és el salari mitjà? Quina empresa té més ofertes?

```
$ sqlite3 feina.db
```

Dins de `sqlite3`, cada consulta acaba en punt i coma, i `.quit` et fa sortir.

## En resum

- **`SELECT ... FROM`:** quines columnes i de quina taula.
- **`WHERE`:** quines files, amb `AND`, `OR` i comparacions.
- **`ORDER BY` i `LIMIT`:** en quin ordre i quantes.
- **`COUNT` i `GROUP BY`:** recomptes i totals per grups.
- **`JOIN`:** uneix taules per la columna que comparteixen.
- **Abans d''esborrar o canviar:** mira primer amb un `SELECT`.

## Preguntes freqüents

### SQL és un llenguatge de programació?

És un llenguatge per consultar dades, no per fer aplicacions completes. Per això es fa servir amb altres: el teu backend en Java, Python o JavaScript envia consultes SQL a la base de dades.

### Quina base de dades aprenc primer: MySQL, PostgreSQL o SQLite?

Per començar, SQLite: no cal instal·lar cap servidor. El que aprenguis serveix gairebé igual a PostgreSQL i MySQL, que són les més demanades a les ofertes. Les diferències entre elles són detalls que aniràs veient.

### Cal escriure les paraules clau en majúscules?

No és obligatori: `select` funciona igual que `SELECT`. S''escriuen en majúscules per costum, perquè així es distingeixen millor dels noms de taules i columnes.

### Me''l preguntaran a l''entrevista tècnica?

En llocs de backend i de dades, és molt probable: solen demanar una consulta amb `WHERE`, `GROUP BY` o `JOIN`. Practica explicant en veu alta què fa cada part de la consulta.',
        'SQL for beginners: your first queries step by step',
        'Learn SQL from scratch with job offer examples: SELECT, WHERE, ORDER BY, GROUP BY and JOIN explained for junior developers preparing for their first tech job.',
        'Almost every application stores its data in a database, and the most common way to talk to it is **SQL**. It shows up in backend, data analysis and QA job offers, and even in frontend ones. The good news: with five or six statements you can already answer a lot of questions.

In this guide you will write your first queries with a familiar example: a small database of job offers.

## What SQL is

SQL (*Structured Query Language*) is the language for querying and changing data in **relational** databases such as PostgreSQL, MySQL or SQLite. They store data in **tables**: each row is a record (a job offer) and each column is one piece of that record (the title, the salary...).

SQL reads almost like an English sentence: "select the title of the jobs where the work mode is remote".

## Our example data

Two tables: `companies` and `jobs`. Each job stores in `company_id` the number of the company that posted it.

```sql
CREATE TABLE companies (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  city TEXT NOT NULL
);

CREATE TABLE jobs (
  id INTEGER PRIMARY KEY,
  title TEXT NOT NULL,
  company_id INTEGER REFERENCES companies(id),
  work_mode TEXT NOT NULL,
  salary INTEGER
);

INSERT INTO companies VALUES
  (1, ''Nubeteca'', ''Madrid''),
  (2, ''Datalia'', ''Barcelona''),
  (3, ''Pixelandia'', ''Valencia'');

INSERT INTO jobs VALUES
  (1, ''Junior frontend developer'', 1, ''remote'', 24000),
  (2, ''Junior data analyst'', 2, ''hybrid'', 26000),
  (3, ''Junior backend developer'', 1, ''on-site'', 25000),
  (4, ''QA tester intern'', 3, ''remote'', 18000);
```

You can copy and run it to practise (at the end we tell you where).

## SELECT: choose which columns to see

```sql
SELECT title, salary FROM jobs;
```

It returns the title and salary of every job. With `SELECT *` you see every column, which is handy for exploring; in real code it is better to ask only for the ones you need.

## WHERE: filter the rows

```sql
SELECT title, salary
FROM jobs
WHERE work_mode = ''remote'';
```

```result
title                      salary
-------------------------  ------
Junior frontend developer  24000
QA tester intern           18000
```

You can combine conditions with `AND` and `OR`, and compare with `>`, `<`, `>=` or `<>` (not equal to):

```sql
SELECT title
FROM jobs
WHERE salary >= 24000 AND work_mode <> ''on-site'';
```

Text goes in single quotes; numbers go without quotes.

## ORDER BY and LIMIT: sort and keep just a few

```sql
SELECT title, salary
FROM jobs
ORDER BY salary DESC
LIMIT 2;
```

```result
title                      salary
-------------------------  ------
Junior data analyst        26000
Junior backend developer   25000
```

`DESC` sorts from highest to lowest; `ASC` (or nothing), from lowest to highest.

## COUNT and GROUP BY: count by group

How many jobs are there for each work mode?

```sql
SELECT work_mode, COUNT(*) AS total
FROM jobs
GROUP BY work_mode
ORDER BY work_mode;
```

```result
work_mode  total
---------  -----
hybrid     1
on-site    1
remote     2
```

As well as `COUNT`, you have `SUM`, `AVG`, `MIN` and `MAX`. `AS` gives the result column a name.

## JOIN: combine two tables

The job only stores the company''s number. To see its name and city, join the two tables on the column they share:

```sql
SELECT jobs.title, companies.name, companies.city
FROM jobs
JOIN companies ON jobs.company_id = companies.id;
```

```result
title                      name        city
-------------------------  ----------  ---------
Junior frontend developer  Nubeteca    Madrid
Junior data analyst        Datalia     Barcelona
Junior backend developer   Nubeteca    Madrid
QA tester intern           Pixelandia  Valencia
```

This `JOIN` (or `INNER JOIN`) only returns rows that have a match in both tables. If you want every job even when it has no company, use `LEFT JOIN`.

## Safety rule: be careful with UPDATE and DELETE

`SELECT` only reads. `UPDATE` and `DELETE` **change or delete data**, and without `WHERE` they affect **every row**:

```sql
DELETE FROM jobs WHERE id = 4;
```

Before an `UPDATE` or a `DELETE`, run a `SELECT` with the same `WHERE` to see which rows you are about to touch. And never practise on the production database.

## How to practise

1. Install **SQLite**, the simplest database: it is a single file and needs no server. If you prefer something visual, **DB Browser for SQLite** is free.
2. Create the example tables with the code above.
3. Answer with queries: which jobs are in Madrid? What is the average salary? Which company has the most jobs?

```
$ sqlite3 jobs.db
```

Inside `sqlite3`, every query ends with a semicolon, and `.quit` takes you out.

## In short

- **`SELECT ... FROM`:** which columns and from which table.
- **`WHERE`:** which rows, with `AND`, `OR` and comparisons.
- **`ORDER BY` and `LIMIT`:** in what order and how many.
- **`COUNT` and `GROUP BY`:** counts and totals by group.
- **`JOIN`:** combines tables on the column they share.
- **Before deleting or changing anything:** look first with a `SELECT`.

## Frequently asked questions

### Is SQL a programming language?

It is a language for querying data, not for building complete applications. That is why it is used alongside others: your backend in Java, Python or JavaScript sends SQL queries to the database.

### Which database should I learn first: MySQL, PostgreSQL or SQLite?

To start, SQLite: there is no server to install. What you learn works almost the same in PostgreSQL and MySQL, which are the ones most often asked for in job offers. The differences between them are details you will pick up along the way.

### Do keywords have to be in capital letters?

No: `select` works just like `SELECT`. They are written in capitals by convention, because it makes them easier to tell apart from table and column names.

### Will they ask me about it in the technical interview?

For backend and data roles, very likely: they often ask for a query with `WHERE`, `GROUP BY` or `JOIN`. Practise explaining out loud what each part of the query does.',
        'SQL, Bases de datos, SELECT, JOIN, PostgreSQL, MySQL, SQLite, Backend, Junior, Bootcamp',
        'SQL, Bases de dades, SELECT, JOIN, PostgreSQL, MySQL, SQLite, Backend, Júnior, Bootcamp',
        'SQL, Databases, SELECT, JOIN, PostgreSQL, MySQL, SQLite, Backend, Junior, Bootcamp',
        true, current_timestamp, current_timestamp, current_timestamp);
