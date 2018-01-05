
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
2. Dans la balise `<script>` qui peut se trouver dans la balise `<head>` ou dans la balise `<body>`.
3. Dans certains attributs de certains éléments HTML, comme `<body onload>` ou `<img onerror>`.

## Fichier externe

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

## Balise `<script>`


## Attributs de certains éléments HTML



[JavaScript sur MDN]: https://developer.mozilla.org/fr/docs/Web/JavaScript
