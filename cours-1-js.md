
**HTML EMBARQUÉ**
=================



# COURS 1 — JAVASCRIPT

# INTRODUCTION

Nous avons vu que le langage HTML permet de définir la structure du contenu d’un document et que le langage CSS permet de mettre en forme ce contenu. Nous allons maintenant voir comment utiliser le langage JavaScript pour rendre ce contenu interactif.



# LE NOM JAVASCRIPT

JavaScript aurait dû s’appeler LiveScript, mais a été renommé par une décision marketing dans le but de capitaliser sur la popularité du langage Java de Sun Microsystems, malgré le fait qu’ils n’aient que très peu en commun. Cela a toujours été une grande source de confusion.

JavaScript est normalisé par l’Ecma International (curieusement en Europe) sous la norme ECMA-262 et sous le nom de langage ECMAScript. Les noms ECMAScript et JavaScript sont donc souvent considérés comme interchangeables. Cepandant, il faut noter que d’autres langages suivent aussi la norme ECMA-262, comme Flash 5 ActionScript d’Adobe ou JScript de Microsoft.

## Pour en savoir plus

- [Differences from ECMA-262 and JavaScript][Differences from ECMA-262 and JavaScript]



# UTILISATION DE JAVASCRIPT

JavaScript est principalement utilisé dans les navigateurs web, mais on le trouve aussi dans d’autres environnements tels que Node.js, Apache CouchDB voire Adobe Acrobat. Dans le cadre de ce cours, nous n’aborderons que l’utilisation de JavaScript dans les navigateurs.

JavaScript permet d’automatiser certaines tâches qui rendront les pages web interactives. Dans le contexte de ce cours, l’utilisation de JavaScript n’a de sens que si l’application est utilisée par un humain.

Exemples d’utilisation :

- Effets visuels animés.
- Vérification des données entrées par un utilisateur.
- Communication automatique avec des appareils IoT.
- ...



# VERSIONS

Curieusement, il est difficile de déterminer la version JavaScript utilisée par les navigateurs web. Chose incroyable, le langage n’offre pas de moyen d’obtenir cette information par programmation. On trouve des *hacks* sur internet, mais aucune solution officielle.

En utisant [un de ces *hacks*][jsfiddle JS version], j’ai trouvé les résultats suivants (6 janvier 2018) :

| JS   | Navigateur                       | OS    |
| ---: | :---                             | :---  |
| 1.3  | Internet Explorer 11.125.16299.0 | Win10 |
| 1.5  | Microsoft Edge 41.16299.15.0     | Win10 |
| 1.5  | Firefox 57.0.4 (64 bits)         | Win10 |
| 1.5  | Firefox 57.0.4 (64 bits)         | macOS |
| 1.7  | Chrome 63.0.3239.132 (64 bits)   | Win10 |
| 1.7  | Chrome 63.0.3239.132 (64 bits)   | macOS |
| 1.7  | Opera 50.0.2762.45               | macOS |
| 1.7  | Opera Neon 1.0.2531.0 (64-bit)   | macOS |
| 1.7  | Safari 11.0.2                    | macOS |

On voit dans la table ci-dessus que la majorité des navigateurs modernes utilisent la version 1.7 de JavaScript. Firefox et Edge utilisent la version 1.5 et Internet Explorer est à la traîne avec la version 1.3. Ces résultats sont surprenants, parce que si en croit [la table de correspondance du site W3Schools (au bas de la page)][JavaScript Versions sur W3Schools], ces versions sont très vieille (informatiquement parlant) :

| JS   | ECMA | Année |
| ---: | :--- | :---  |
| 1.3  | 1    | 1998  |
| 1.5  | 3    | 2000  |
| 1.7  | 3    | 2006  |

## Pour en savoir plus

[JavaScript sur MDN][JavaScript sur MDN]
[Une réintroduction à JavaScript sur MDN][Une réintroduction à JavaScript sur MDN]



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

Pour faire appel à ce script, il faut inclure la balise `<script>` ci-dessous dans le fichier HTML :

    <script src="index.js"></script>

Le plus souvent, on l’inclura juste avant la fermeture de la balise `</body>` car ceci a l’avantage de nous assurer que l’agent utilisateur a connaissance de toute la structure du fichier avant d’exécuter le script. Cependant, il est possible d’intégrer la balise `<script>` presque n’importe où dans le fichier et on la trouve souvent dans la balise `<head>`.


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

> On remarque également que c’est la même balise `<script>` qui est utilisée que le code JS soit externe ou interne à la page HTML. Par contraste, CSS utilise la balise `<style>` pour le code interne et la balise `<link>` pour le code externe.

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

[Une réintroduction à JavaScript sur MDN]: https://developer.mozilla.org/fr/docs/Web/JavaScript/Une_r%C3%A9introduction_%C3%A0_JavaScript

[Differences from ECMA-262 and JavaScript]: https://docstore.mik.ua/orelly/web2/action/appd_01.htm

[JavaScript Versions sur W3Schools]: https://www.w3schools.com/js/js_versions.asp

[jsfiddle JS version]: http://jsfiddle.net/Ac6CT/