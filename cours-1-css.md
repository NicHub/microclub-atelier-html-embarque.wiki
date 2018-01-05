
**HTML EMBARQUÉ**
=================



# COURS 1 — CSS

# INTRODUCTION

Nous avons vu que le langage HTML permet de définir la structure du contenu d’un document. Nous allons maintenant voir comment mettre en forme l’apparence de ce contenu grâce au langage CSS.

CSS signifie *Cascading Style Sheet*, c’est à dire *Feuilles de style en cascade*. CSS fait appel à des sélecteurs qui permettent d’appliquer les styles aux différents élements HTML.

## Pour en savoir plus

[CSS sur MDN][CSS sur MDN]



# POSITION DU CSS

Les instructions CSS peuvent être définies dans 3 endroits différents :

1. Dans un ou plusieurs fichiers externes.
2. Dans la balise `<style>` qui doit se trouver elle-même dans la balise `<head>`.
3. Dans l’attribut `style` d’un élément HTML.

## Fichier externe

L’avantage du fichier CSS externe est qu’il permet de réunir toutes les informations de style en un seul fichier qui pourra être utilisé par toutes les pages HTML d’un site, aussi grand soit-il. Ceci permet de minimiser la bande passante et d’accélérer le rendu puisque les agents utilisateurs peuvent garder la feuille de style en cache.

Voici un exemple de fichier CSS (style.css) :

    p {
        color: firebrick;
    }

Pour faire appel à ce fichier, il faut inclure la balise `<link>` dans le document HTML, généralement à l’intérieur de la balise `<head>`, mais la norme HTML 5 permet de positionner cette balise dans le `<body>` également.

    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="utf-8" />
        <title>CSS</title>
        <link rel="stylesheet" href="style.css" />
    </head>
    <body>
        <p>Hello Microclub !</p>
    </body>
    </html>

## Balise `<style>`

Si l’on désire appliquer des styles dans un seul fichier, il est alors possible de placer les instructions CSS dans la balise `<style>` qui doit se trouver dans la balise `<head>` du fichier HTML.

Cette façon de faire est particulièrement utile pour les projets ne contenant qu’un seul fichier, que l’on rencontrera souvent dans le monde de l’IoT.

On peut aussi utiliser cette méthode pour créer des exceptions pour une page donnée dans un site web contenant plusieurs pages.

C’est aussi un moyen de forcer les agents utilisateurs à ne pas réutiliser les informations de leur cache.

    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="utf-8" />
        <title>CSS</title>
        <style>
            p {
                color: aqua;
            }
        </style>
    </head>
    <body>
        <p>Hello Microclub !</p>
    </body>
    </html>

## Attribut `style` d’un élément HTML

Cette méthode est analogue à celle que l’on utiliserait dans un logciel de traitement de texte, c’est-à-dire que l’on applique le style directement à l’élément concerné.

Elle doit être utilisée le moins souvent possible, car elle augmente considérablement la taille des fichiers et diminue la lisibité. Google pénalise aussi cette pratique lors de l’indexation si en croit leur outil [PageSpeed Insights][Google Insights].

Cala dit, c’est un bon moyen de créer une exception pour un élément donné, mais nous en verrons un autre plus loin.

    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="utf-8" />
        <title>CSS</title>
    </head>
    <body>
        <p style="color: blueviolet">Hello Microclub !</p>
    </body>
    </html>



# LA SYNTAXE

Pour apprendre les bases de la syntaxe CSS, nous allons utiliser l’exemple ci-dessous ([adapté de l’exemple sur MDN][syntaxe CSS MDN]).

fichier `syntaxe.css`

    body {
        font: 1em/150% "Helvetica Neue", Arial, monospace;
        padding: 1em;
        margin: 20px auto;
        max-width: 33em;
    }

    @media (min-width: 768px) {
        body {
            border: 1px solid chocolate;
        }
    }

    h1 {
        font-size: 1.5em;
    }

    div p, #id:first-line {
        background-color: antiquewhite;
        color: cadetblue;
    }

    div p {
        margin: 0;
        padding: 1em;
    }

    div p + p {
        padding-top: 0;
    }


fichier `syntaxe.html`

    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="utf-8" />
        <title>Syntaxe CSS</title>
        <link rel="stylesheet" href="syntaxe.css" />
    </head>
    <body>
        <h1>Un exemple simple</h1>

        <p id="id">Lorem ipsum dolor sit amet, consectetur adipiscing elit.
           Nulla eget sapien volutpat, blandit tortor sit amet, consequat
           sem. Mauris suscipit nunc eu mi lobortis, in porttitor nulla
           tempor. Suspendisse ante erat, eleifend auctor dictum in,
           viverra eu elit.</p>

        <div>
          <p>Nullam sit amet augue consequat, tristique enim non, varius
             orci. Vivamus bibendum elit turpis, sit amet fringilla neque
             mollis sed. Donec semper, nibh molestie maximus pretium, tellus
             nibh molestie leo, vitae vulputate ante turpis a eros.</p>

          <p>Vestibulum pharetra metus id quam dignissim, ac maximus libero
             efficitur. Nullam hendrerit diam nisl. Nullam feugiat semper
             ipsum a pharetra. Ut posuere varius consectetur. Sed purus nunc,
             fringilla laoreet risus vitae, laoreet dapibus diam.</p>
        </div>
    </body>
    </html>

## Anatomie d’une règle CSS

Une règle CSS se présente sous la forme suivante :

    sélecteur1, sélecteur2 {
        propriété1: valeur1;
        propriété2: valeur2;
    }

Voici un exemple réel de règle :

    div p, #id:first-line {
        background-color: antiquewhite;
        color: cadetblue;
    }

On voit qu’une règle est composée de la manière suivante :

- Un ou plusieurs **sélecteurs** séparés par des virgules, ici `div p` et `#id:first-line`.
- Un bloc délimité par des accolades `{}`.
- Un **bloc** peut être vide ou contenir une ou plusieurs **déclarations**, ici `background-color: antiquewhite;` et `color: cadetblue;`.
- Chaque déclaration est constituée de **propriétés** et de **valeurs** séparées du caractère deux points (`:`).
- Les déclarations sont terminées par un point-virgule.
- Le point-virgule est optionnel (mais recommandé) pour la dernière déclaration d’un bloc.
- Les déclarations peuvent être mises sur une ou plusieurs lignes.

> **CSS est sensible à la casse.**

## Pour en savoir plus

- [Les déclarations CSS MDN][Les déclarations CSS MDN]
- [Les blocs CSS MDN][Les blocs CSS MDN]
- [Les règles CSS MDN][Les règles CSS MDN]

## Les instructions CSS

[Les instructions CSS MDN][Les instructions CSS MDN]



# LA CASCADE

Comme son nom l’indique, CSS agit en cascade, ce qui signifie que les définitions de style sont lues les unes après les autres et que si deux règles sont identiques, c’est la dernière qui sera appliquée.

Dans l’exemple ci-dessous, la couleur du texte à l’intérieur des balises `<p>` est définie 3 fois. Pour être exhaustif, il faut aussi mentionner que les agents utilisateurs appliquent eux aussi des styles par défaut et qu’ils peuvent permettre aux utilisateurs de créer leurs propres styles. Donc, l’agent utilisateurs lira les 5 sources suivantes et dans cet ordre :

1. Style par défaut de l’agent utilisateur ⇒ *black*
2. Utilisateur de l’agent utilisateur ⇒ *not set*
3. Fichier externe (style.css) ⇒ *firebrick*
4. Balise `<style>` ⇒ *aqua*
5. Attribut `style` de l’élément `<p>` ⇒ *blueviolet*

Les règles de cascade imposent que si des règles sont en concurrence, c’est la dernière qui est appliquée. Donc dans l’exemple ci-dessous, la couleur du texte sera *blueviolet*.

    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="utf-8" />
        <title>CSS</title>

        <!-- Lorsque l’agent utilisateur arrive ici,
        il a déjà chargé ses styles par défaut ainsi
        que les styles personnels de l’utilisateur. -->

        <!-- Ici l’agent utilisateur charge le fichier
        style.css -->
        <link rel="stylesheet" href="style.css" />

        <!-- Ici l’agent utilisateur charge les styles
        déclarés dans la balise “style” -->
        <style>
            p {
                color: aqua;
            }
        </style>
    </head>
    <body>
        <!-- Ici l’agent utilisateur applique le style
        indiqué dans l’attribut “style” -->
        <p style="color: blueviolet">Hello Microclub !</p>
    </body>
    </html>



# LA PONDÉRATION




[CSS sur MDN]: https://developer.mozilla.org/fr/Apprendre/CSS

[Google Insights]: https://developers.google.com/speed/pagespeed/insights/?hl=fr

[syntaxe CSS MDN]: https://developer.mozilla.org/fr/Apprendre/CSS/Introduction_%C3%A0_CSS/La_syntaxe

[Les déclarations CSS MDN]: https://developer.mozilla.org/fr/Apprendre/CSS/Introduction_%C3%A0_CSS/La_syntaxe#Les_d%C3%A9clarations_CSS

[Les blocs CSS MDN]: https://developer.mozilla.org/fr/Apprendre/CSS/Introduction_%C3%A0_CSS/La_syntaxe#Les_blocs_CSS

[Les règles CSS MDN]: https://developer.mozilla.org/fr/Apprendre/CSS/Introduction_%C3%A0_CSS/La_syntaxe#Les_r%C3%A8gles_CSS

[Les instructions CSS MDN]: https://developer.mozilla.org/fr/Apprendre/CSS/Introduction_%C3%A0_CSS/La_syntaxe#Les_r%C3%A8gles_CSS