update guides
set content    = replace(content,
                         'prueba el [rosco del commit](/rosco-del-commit): la A empieza por API',
                         'prueba [La C de commit](/la-c-de-commit): con la A, API'),
    content_ca = replace(content_ca,
                         'prova el [rosco del commit](/rosco-del-commit): l’A comença per API',
                         'prova [La C de commit](/la-c-de-commit): amb la A, API'),
    content_en = replace(content_en,
                         'try the [Commit Wheel](/rosco-del-commit): A is for API',
                         'try [C is for Commit](/la-c-de-commit): with A, API')
where slug = 'que-es-una-api';
