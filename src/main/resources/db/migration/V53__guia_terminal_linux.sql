insert into guides (slug, category, title, description, content, title_ca, description_ca, content_ca,
                    title_en, description_en, content_en, keywords, keywords_ca, keywords_en,
                    published, published_at, created_at, updated_at)
values ('terminal-linux-para-principiantes',
        'PRIMEROS_PASOS',
        'Terminal Linux para principiantes: antes de tocar nada, mira dónde estás',
        'Qué es la terminal de Linux, por qué te la piden en el primer empleo tech aunque uses Windows, cómo abrirla y tres comandos de solo lectura para orientarte sin miedo.',
        'El mayor freno al abrir una terminal por primera vez es pensar *«¿y si escribo algo y rompo el ordenador?»*. Una buena práctica en administración de sistemas es mirar y diagnosticar antes de modificar nada.

Los comandos de solo lectura son como encender la luz en una habitación a oscuras: te enseñan lo que hay, pero no crean, mueven ni borran nada.

## Qué es la terminal de Linux

La terminal es una ventana donde das órdenes al sistema escribiendo texto en lugar de hacer clic. Dentro funciona la *shell*, el programa que interpreta lo que escribes. Es rápida, permite automatizar tareas y es una de las herramientas más usadas para manejar servidores.

## Por qué la piden en las ofertas (aunque uses Windows)

La mayoría de los servidores, los contenedores Docker y los servicios en la nube corren sobre Linux. Tarde o temprano tendrás que conectarte a una consola así para desplegar tu aplicación o revisar un error. Perderle el miedo desde el principio te da soltura en cualquier equipo técnico.

## Cómo abrirla en tu equipo

- **Ubuntu:** pulsa `Ctrl + Alt + T`. En otras distribuciones el atajo puede variar.
- **macOS:** abre **Terminal** con `Cmd + Espacio`.
- **Windows:** usa **Git Bash** (viene con Git) o una terminal de **WSL** si ya tienes una distribución Linux instalada. Ojo: WSL es un Linux aparte, con su propio sistema de archivos; Git Bash ve tus carpetas de Windows.

## Tus primeros comandos

Prueba estos comandos de uno en uno; ninguno modifica nada. Las salidas son un ejemplo: verás tu propio usuario y tus carpetas. No escribas el `$`: solo indica que la terminal espera órdenes.

### pwd: en qué carpeta estás

```
$ pwd
/home/usuario
```

Significa *Print Working Directory*. Si te pierdes, escribe `pwd` y pulsa Enter.

### whoami: con qué usuario trabajas

```
$ whoami
usuario
```

Si ves `root`, tienes permisos de administración total y un error puede ser grave; lo habitual es ver tu nombre.

### ls -a: qué hay en la carpeta

```
$ ls -a
.  ..  .bashrc  .config  Descargas  Documentos  Escritorio
```

Incluye los ocultos, que empiezan por punto (`.bashrc`, `.config`; en Mac, `.zshrc`). `.` y `..` son la carpeta actual y la superior.

## Regla de seguridad desde el día 1

Los comandos de hoy solo leen. Para todo lo demás, **no ejecutes nada que no entiendas**, y menos si lo has copiado de internet. Desconfía de `sudo`, `rm`, `chmod -R` y `curl ... | bash`, que descarga y ejecuta código sin revisarlo. Antes de borrar algo, confirma dónde estás con `pwd` y `ls`.

## Cómo practicar

1. Ejecuta `ls` y fíjate en el resultado.
2. Ejecuta `ls -a` y compara ambas listas.
3. Identifica qué sale solo con `-a`: son los archivos ocultos.

## En resumen

- **`pwd`:** tu ruta actual.
- **`whoami`:** tu usuario.
- **`ls -a`:** todo el contenido, ocultos incluidos.
- **Antes de tocar nada:** mira primero y no pegues órdenes que no entiendas.

## Preguntas frecuentes

### ¿Puedo romper algo con estos tres comandos?

No, solo leen. Si te equivocas al teclear (por ejemplo, `pwdd`), la terminal avisa de que no lo reconoce y no hace nada.

### ¿Qué veremos en la siguiente píldora?

Moverte entre carpetas con `cd` y leer archivos. Después llegaremos a comandos que sí modifican, como `mkdir`, con más cuidado.',
        'Terminal Linux per a principiants: abans de tocar res, mira on ets',
        'Què és el terminal de Linux, per què te''l demanen a la primera feina tech encara que facis servir Windows, com obrir-lo i tres ordres de només lectura per orientar-te sense por.',
        'El que més frena quan obres un terminal per primera vegada és pensar *«i si escric alguna cosa i espatllo l''ordinador?»*. Una bona pràctica en administració de sistemes és mirar i diagnosticar abans de modificar res.

Les ordres de només lectura són com encendre el llum en una habitació a les fosques: et mostren el que hi ha, però no creen, no mouen ni esborren res.

## Què és el terminal de Linux

El terminal és una finestra on dones ordres al sistema escrivint text en lloc de fer clic. A dins funciona la *shell*, el programa que interpreta el que escrius. És ràpid, permet automatitzar tasques i és una de les eines més utilitzades per gestionar servidors.

## Per què el demanen a les ofertes (encara que facis servir Windows)

La majoria dels servidors, els contenidors Docker i els serveis al núvol funcionen amb Linux. Tard o d''hora t''hi hauràs de connectar per desplegar la teva aplicació o revisar un error. Perdre-li la por des del principi et dona soltesa en qualsevol equip tècnic.

## Com obrir-lo al teu ordinador

- **Ubuntu:** prem `Ctrl + Alt + T`. En altres distribucions la drecera pot canviar.
- **macOS:** obre **Terminal** amb `Cmd + Espai`.
- **Windows:** fes servir **Git Bash** (ve amb Git) o un terminal de **WSL** si ja tens una distribució Linux instal·lada. Compte: WSL és un Linux a part, amb el seu propi sistema de fitxers; Git Bash veu les teves carpetes de Windows.

## Les teves primeres ordres

Prova aquestes ordres d''una en una; cap no modifica res. Les sortides són un exemple: hi veuràs el teu usuari i les teves carpetes. No escriguis el `$`: només indica que el terminal espera ordres.

### pwd: a quina carpeta ets

```
$ pwd
/home/usuari
```

Vol dir *Print Working Directory*. Si et perds, escriu `pwd` i prem Enter.

### whoami: amb quin usuari treballes

```
$ whoami
usuari
```

Si hi veus `root`, tens permisos d''administració total i un error pot ser greu; el més habitual és veure-hi el teu nom.

### ls -a: què hi ha a la carpeta

```
$ ls -a
.  ..  .bashrc  .config  Baixades  Documents  Escriptori
```

Inclou els fitxers ocults, que comencen per punt (`.bashrc`, `.config`; al Mac, `.zshrc`). `.` i `..` són la carpeta actual i la superior.

## Norma de seguretat des del primer dia

Les ordres d''avui només llegeixen. Per a tota la resta, **no executis res que no entenguis**, i encara menys si l''has copiat d''internet. Desconfia de `sudo`, `rm`, `chmod -R` i `curl ... | bash`, que descarrega i executa codi sense revisar-lo. Abans d''esborrar res, confirma on ets amb `pwd` i `ls`.

## Com practicar

1. Executa `ls` i fixa''t en el resultat.
2. Executa `ls -a` i compara les dues llistes.
3. Identifica què surt només amb `-a`: són els fitxers ocults.

## En resum

- **`pwd`:** la teva ruta actual.
- **`whoami`:** el teu usuari.
- **`ls -a`:** tot el contingut, ocults inclosos.
- **Abans de tocar res:** mira primer i no enganxis ordres que no entenguis.

## Preguntes freqüents

### Puc espatllar alguna cosa amb aquestes tres ordres?

No, només llegeixen. Si t''equivoques en teclejar (per exemple, `pwdd`), el terminal avisa que no la reconeix i no fa res.

### Què veurem a la propera píndola?

Moure''t entre carpetes amb `cd` i llegir fitxers. Després arribarem a ordres que sí que modifiquen, com `mkdir`, amb més cura.',
        'Linux terminal for beginners: before you touch anything, check where you are',
        'What the Linux terminal is, why junior tech jobs ask for it even if you use Windows, how to open it and three read-only commands to find your way around without fear.',
        'The biggest hurdle when you open a terminal for the first time is thinking *"what if I type something and break my computer?"*. A good habit in systems administration is to look and diagnose before changing anything.

Read-only commands are like switching on the light in a dark room: they show you what is there, but they don''t create, move or delete anything.

## What the Linux terminal is

The terminal is a window where you give the system instructions by typing text instead of clicking. Inside it runs the *shell*, the program that interprets what you type. It is fast, lets you automate tasks and is one of the most widely used tools for managing servers.

## Why job offers ask for it (even if you use Windows)

Most servers, Docker containers and cloud services run on Linux. Sooner or later you will have to connect to a console like this to deploy your app or look into an error. Losing your fear of it from the start makes you comfortable in any tech team.

## How to open it on your computer

- **Ubuntu:** press `Ctrl + Alt + T`. On other distributions the shortcut may differ.
- **macOS:** open **Terminal** with `Cmd + Space`.
- **Windows:** use **Git Bash** (it comes with Git) or a **WSL** terminal if you already have a Linux distribution installed. Note: WSL is a separate Linux with its own file system; Git Bash sees your Windows folders.

## Your first commands

Try these commands one at a time; none of them changes anything. The outputs are an example: you will see your own user and folders. Don''t type the `$`: it only shows that the terminal is waiting for a command.

### pwd: which folder you are in

```
$ pwd
/home/user
```

It stands for *Print Working Directory*. If you get lost, type `pwd` and press Enter.

### whoami: which user you are working as

```
$ whoami
user
```

If you see `root`, you have full administrator permissions and a mistake can be serious; you would normally see your own name.

### ls -a: what is in the folder

```
$ ls -a
.  ..  .bashrc  .config  Desktop  Documents  Downloads
```

It includes hidden files, which start with a dot (`.bashrc`, `.config`; on a Mac, `.zshrc`). `.` and `..` are the current folder and the one above it.

## Safety rule from day one

Today''s commands only read. For everything else, **don''t run anything you don''t understand**, especially if you copied it from the internet. Be wary of `sudo`, `rm`, `chmod -R` and `curl ... | bash`, which downloads and runs code without checking it. Before deleting anything, confirm where you are with `pwd` and `ls`.

## How to practise

1. Run `ls` and look at the result.
2. Run `ls -a` and compare the two lists.
3. Spot what only appears with `-a`: those are the hidden files.

## In short

- **`pwd`:** your current path.
- **`whoami`:** your user.
- **`ls -a`:** everything in the folder, hidden files included.
- **Before touching anything:** look first and don''t paste commands you don''t understand.

## Frequently asked questions

### Can I break something with these three commands?

No, they only read. If you make a typo (for example, `pwdd`), the terminal tells you it doesn''t recognise it and does nothing.

### What will the next guide cover?

Moving between folders with `cd` and reading files. After that we''ll get to commands that do make changes, like `mkdir`, with more care.',
        'Terminal, Linux, Comandos, pwd, whoami, ls, Bash, Primeros pasos, Junior, Bootcamp',
        'Terminal, Linux, Ordres, pwd, whoami, ls, Bash, Primers passos, Júnior, Bootcamp',
        'Terminal, Linux, Commands, pwd, whoami, ls, Bash, First steps, Junior, Bootcamp',
        true, current_timestamp, current_timestamp, current_timestamp);
