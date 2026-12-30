# Calculator pour Nelson

Une calculatrice de bureau integree a Nelson, utilisable a la souris comme au
clavier. La fenetre s'adapte a la taille de l'ecran et conserve la session en
cours.

## Demarrage

Depuis Nelson, chargez la toolbox puis ouvrez la calculatrice :

```nelson
run('D:/Developpements/Github/calculator/loader.m')
Ti()
```

Saisissez une expression dans l'ecran principal et validez avec **ENTER**.

```text
2 + 3 * 4
sin(30)
factor(x^2 - 1, x)
6 * 7 -> answer
```

Les calculs precedents et les variables enregistrees restent disponibles dans
la session. Les menus **MODE** et **APPS** permettent d'adapter l'environnement
au travail en cours.

## Verification

Pour controler l'installation sans afficher la fenetre :

```nelson
fig = Ti('Visible', 'off');
close(fig)
```

Les calculs symboliques necessitent SymPy et la passerelle Python de Nelson.

## Limites connues

L'execution de code machine, les applications installables et les unites
integrees directement aux expressions ne sont pas emulees. La calculatrice
affiche une erreur explicite et reste utilisable lorsqu'une de ces fonctions
est demandee. Les conversions restent disponibles dans **Unit Conversion** et
avec `tmpCnv` pour les temperatures.
