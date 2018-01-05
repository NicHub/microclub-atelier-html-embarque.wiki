
**HTML EMBARQUÉ**
=================



# COURS 1 — JAVASCRIPT

# INTRODUCTION

Nous avons vu que le langage HTML permet de définir la structure du contenu d’un document et que le langage CSS permet de mettre en forme ce contenu. Nous allons maintenant voir comment utiliser le langage JavaScript pour rendre ce contenu interactif.

## Pour en savoir plus

[JavaScript sur MDN][JavaScript sur MDN]



# POSITION DES SCRIPTS

À l’instar des feuilles de style CSS, le code JavaScript peut être défini dans 3 endroits différents :

1. Dans un ou plusieurs fichiers externes.
2. Dans une ou plusieurs balises `<script>` qui peuvent se trouver dans la balise `<head>` ou dans la balise `<body>`.
3. Dans certains attributs de certains éléments HTML, comme `<body onload>` ou `<img onerror>`.

## JS dans des fichiers externes

Les avantages de placer le code JS dans un ou plusieurs fichiers externes sont les mêmes que pour les fichiers CSS, c’est-à-dire que les informations ne seront téléchargées qu’une fois et mises en cache par les agents utilisateurs. De plus, plusieurs fichiers peuvent être regroupés en un seul pour minimiser le nombre de requêtes HTTP.

Voici un exemple de fichier JS :

    "use strict";
    function main()
    {
        var now = new Date();
        console.log("Début du script " + now.getTime());
    }
    main();

Pour faire appel à ce script, il faut inclure la balise `<script>` dans le fichier HTML. Le plus souvent, on l’inclura juste avant la fermeture de la balise `</body>` car ceci a l’avantage de nous assurer que l’agent utilisateur a connaissance de toute la structure du fichier avant d’exécuter le script. Cependant, il est possible d’intégrer la balise `<script>` presque n’importe où dans le fichier et on la trouve souvent dans la balise `<head>`.

    <script src="index.js"></script>

## JS dans une balise `<script>`

Les avantages de placer le code JS dans un fichier qui contient les instructions JS et HTML sont les même que pour le CSS (s’y référer pour plus de détails).

Voici un exemple de balises `<script>` intégrées au fichier HTML. On peut observer que ces balises peuvent être placées indiféremment dans la section `head` ou `body` et que la variable `now` et la fonction `main` définies dans le premier script sont globales et peuvent donc être réutilisées dans les script suivants.

    <!DOCTYPE html>
    <html>
        <head>
            <meta charset=utf-8 />
            <title>JS</title>
            <script>
                "use strict";
                var now = new Date();
                function main()
                {
                    console.log("Début du script " + now.getTime());
                }
                main();
            </script>
        </head>
        <body>
            <script>
                "use strict";
                main();
            </script>
            <script>
                "use strict";
                console.log("Début du script " + now.getTime());
            </script>
        </body>
    </html>

De la même manière si une fonction ou une variable sont définies dans un fichiers externe, on peut y accéder dans un script de la page HTML.

## JS dans les attributs de certains éléments HTML

Certains éléments HTML possèdent des attributs qui acceptent du code JavaScript. Par exemple, dans le code ci-dessous, on voit que l’élément `<body>` a des attributs `onload` et `onclick` qui contiennent du code JavaScript.

- `onload` ⇒ est exécuté lorsque la page est chargée.
- `onclick` ⇒ est exécuté lorsque le `body` est cliqué.

On voit aussi qu’un script externe est appelé (`<script src="index.js"></script>`) et que la fonction `main()` qui y est définie est utilisée par l’attribut `onload`.

De la même manière, la variable `cpt` définie dans le script à la fin du `head` peut être utilisée par le JS de l’attribut `onclick`

> À noter que le préfixe `javascript:` est optionnel, sauf lorsqu’on utilise du JavaScript dans un attribut `href`.

    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="utf-8" />
        <title>JS dans les attributs</title>
        <style>
            body {
                height: 500px;
                width: 80%;
                border: 1px solid chocolate;
            }
        </style>
        <script src="index.js"></script>
        <script>
            "use strict";
            var cpt = 0;
        </script>
    </head>
    <body onload="javascript:main()"
          onclick="javascript:
                   cpt += 1;
                   console.log('body onclick ' + cpt)">
    </body>
    </html>



[JavaScript sur MDN]: https://developer.mozilla.org/fr/docs/Web/JavaScript
