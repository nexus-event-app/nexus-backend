update guides
set content    = replace(content,
                         'Y si quieres repasar estos términos jugando, prueba [La C de commit](/la-c-de-commit): con la A, API.',
                         'Y si quieres repasar estos términos, tienes el [glosario](/glosario).'),
    content_ca = replace(content_ca,
                         'I si vols repassar aquests termes jugant, prova [La C de commit](/la-c-de-commit): amb la A, API.',
                         'I si vols repassar aquests termes, tens el [glossari](/glosario).'),
    content_en = replace(content_en,
                         'And if you want to review these terms by playing, try [C is for Commit](/la-c-de-commit): with A, API.',
                         'And if you want to review these terms, check the [glossary](/glosario).')
where slug = 'que-es-una-api';
