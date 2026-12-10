#import "../../common/lib.typ": *

= Chute libre

#learning-objectives((
  "Invalider les croyances sur la chute libre",
  "Déterminer les équations du mouvement en chute libre",
  "Connaitre les facteurs déterminants de la chute libre",
))

#see-handbook[Chapitre 6]

La #link("https://fr.wikipedia.org/wiki/Chute_libre,_cin%C3%A9matique")[chute libre] est un cas simple de la mécanique qui est très utile à connaitre pour l'enseignement de l'éducation physique.
En effet, la chute libre ne désigne pas uniquement les activités comportant de longues chutes, comme le saut en parachute ou le plongeon depuis une falaise, mais toutes les situations où un système (#eg, athlète, balle, ballon) n'est plus en contact avec l'environnement.
De ce fait, la course est une succession de phases de contact et de phases de chute libre; un lancer en athlétisme ou dans un sport collectif constitue également une phase de chute libre pour le projectile, etc.
Nous allons voir que, contrairement au sens commun, tous les objets se comportent de la même façon en chute libre et que seuls les paramètres au décollage déterminent la cinématique... du moins en l'absence de frottement avec l'air (@vid:free-fall-air-resistance-demo).

#video-figure(
  caption: [Démonstration d'une chute et d'une chute libre (sans résistance de l'air).],
  url: "https://www.youtube.com/watch?v=E43-CfukEgs",
)<vid:free-fall-air-resistance-demo>

#interesting-note[
  Par exemple, prenons tout d'abord deux pièces, l'une de #qty[2][\$] et l'autre de #qty[0.10][\$].
  Les deux pièces ont des masses différentes.
  Laquelle tombe le plus vite?
  Le sens commun voudrait que la pièce de #qty[2][\$] soit plus "rapide"; il n'en est rien.
  La première expérience consiste à placer les pièces l'une sur l'autre (#qty[2][\$] sous #qty[0.10][\$], puis l'inverse) et à observer si elles se décollent.
  Ensuite, il est possible de répéter le test en laissant #qty[1][cm] entre les pièces et d'observer si cet espace est conservé ou non.
  Le même type d'expérience peut être reproduit avec une bille d'acier et une feuille de papier pliée aussi petit que possible.

  En effet, une feuille non pliée présente une grande résistance aérodynamique, un aspect de la mécanique qui fera l'objet d'un autre chapitre.
  Nous ne nous intéressons ici qu'à des systèmes soumis uniquement à leur poids.
]

== Le système en chute libre
Intéressons-nous à un boulet de masse $m$ en chute libre.
Il a été lancé à $t_i = #qty[0][s]$ avec une vitesse $v_i$ et un angle d'éjection $theta$.
On peut représenter tous ces paramètres dans le repère $x O y$ par le schéma de la @fig:shot-put-initial-conditions:

#figure(
  scaled-include(path("media/boulet-conditions-initiales.typ"), width: 80%),
  caption: [Conditions initiales d'un boulet en chute libre : position $(x_i, y_i)$, vitesse $arrow(v)_i$ et ses composantes, et poids $arrow(W)$.],
)<fig:shot-put-initial-conditions>


Lorsque seuls la norme de la vitesse et l'angle d'éjection sont donnés, il faut calculer les composantes du vecteur vitesse, c'est-à-dire calculer la vitesse verticale et la vitesse horizontale en utilisant les formules trigonométriques du triangle rectangle (@fig:right-triangle-trigonometry).
On peut utiliser le moyen mnémotechnique *CAH SOH TOA* pour "_casse-toi_": #strong[C]osinus = #strong[A]djacent sur #strong[H]ypoténuse; #strong[S]inus \= #strong[O]pposé sur #strong[H]ypoténuse; #strong[T]angente \= #strong[O]pposé sur #strong[A]djacent.
Certaines personnes préfèrent *SOH CAH TOA*.

#figure(caption: [Rappel de la trigonométrie dans le triangle rectangle.])[
  #grid(
    columns: (50%, 1fr),
    align: horizon,
    scaled-include(path("media/triangle-trigonometrie.typ"), width: 100%),
    $
      cos(theta) & = "adjacent" / "hypoténuse" = (A C)/(A B) \
      sin(theta) & = "opposé" / "hypoténuse" = (B C)/(A B) \
      tan(theta) & = sin(θ)/cos(θ) = "opposé" / "adjacent" = (B C)/(A C)
    $,
  )
]<fig:right-triangle-trigonometry>


Dans notre cas, nous obtenons les vitesses horizontale ($v_x$) et verticale ($v_y$) à partir de la norme du vecteur de vitesse ($arrow(v)$) par:
$
  v_x = norm(arrow(v)) cos(theta) \
  v_y = norm(arrow(v)) sin(theta) \
$
où $v$ est l'hypoténuse, $v_x$ est le côté adjacent et $v_y$ est le côté opposé.

== Selon le principe fondamental de la dynamique
D'après le principe fondamental de la dynamique, la somme des forces extérieures est égale au produit de la masse $m$ par l'accélération $a$ du centre de masse du système: $sum_k arrow(F)_k = m arrow(a)$.
La seule force appliquée au système étudié (on néglige les frottements aérodynamiques) est son poids ($arrow(W)$), soit $sum_k arrow(F)_k = arrow(W) = m arrow(g)$.
Des deux équations précédentes, on obtient $m arrow(a) = m arrow(g)$ ou $arrow(a) = arrow(g)$ après avoir simplifié la masse.
L'accélération d'un corps en chute libre dépend donc uniquement de la gravité.
La masse, la forme ou la couleur n'interviennent pas dans l'équation du mouvement.
Dans le repère $x O y$ que nous avons défini plus haut, la gravité a pour valeur:
$arrow(a) = vec(0, -9.81) #unit[m/s^2]$, où $0$ correspond à l'accélération selon l'horizontale $x$ et $-9.81$ correspond à l'accélération selon la verticale $y$.
En d'autres mots, comme la gravité est verticale, dirigée vers le bas et de norme #qty[9.81][m / s^2], l'accélération horizontale est nulle et la composante verticale vaut $-9.81$ car le sens positif est orienté vers le haut.

Il est alors possible, en connaissant l'accélération au cours du mouvement et les conditions initiales, de calculer les vitesses et les positions horizontales et verticales de l'objet à tout instant.
On se retrouve dans le cas d'un mouvement rectiligne uniforme à l'horizontale et d'un mouvement linéairement accéléré à la verticale.

*Selon l'axe $O_x$* (horizontal), l'accélération est nulle: $a_x (t) = 0$.
Ainsi, la vitesse à tout instant $t$ est égale à la vitesse de décollage $v_x (t) = v_x_i$.
La position horizontale est donc une fonction linéaire de la vitesse et du temps.
Il faut également ajouter la position initiale qui n'est pas toujours #qty[0][m]: $x(t) & =v_x_i t + x_i$.

Personne n'a jamais observé (dans des conditions sans vent) un objet en chute libre revenir en arrière ou subitement accélérer selon la direction horizontale.
On peut en extraire des conséquences directes pour le sport et l'éducation physique:

- il faut placer des tapis de réception qui tiennent compte de la durée de vol et de la vitesse initiale;
- pour aller loin, le projectile (disque, poids, etc.) doit avoir une grande vitesse horizontale et un temps de vol important;
- la position initiale compte également, d'où l'importance de travailler sur des marques précises en sauts en longueur et en hauteur ou dans les lancers en athlétisme.
  Il faut tout autant tenir compte de la position verticale.
  L'importance de la position initiale sera développée dans un prochain chapitre, sur la géométrie des masses.

*Selon l'axe $O_y$* (vertical), l'accélération est celle de la gravité: $a_y (t) = -9.81$.
La vitesse verticale diminue de façon constante (de #qty[9.81][m/s] chaque seconde).
Le plus souvent, l'objet est lancé avec une vitesse positive (orientée vers le haut); cette vitesse va diminuer au cours du temps sous l'effet de la gravité jusqu'à devenir nulle.
Le projectile a alors atteint le sommet de sa trajectoire.
Sa vitesse qui était positive puis nulle devient à présent négative; elle continue de décroitre jusqu'à toucher le sol.
L'expression de la vitesse verticale est $v_y (t) = v_y_i + (-9.81) t$.
Comme le mouvement de chute libre selon l'axe vertical est uniformément accéléré, l'expression de la position dépend du temps au carré: $y(t) = y_i + v_y_i t + 1/2 (-9.81) t^2$.

== Équation de la trajectoire
L'équation de la trajectoire de la chute libre est une équation qui donne la position verticale en fonction de la position horizontale, sans faire intervenir le temps.
Pour simplifier le développement, nous allons placer l'origine du repère en $vec(x_0, y_0)$, soit à la position initiale, ce qui donne $x_i = 0$ et $y_i = 0$.
Repartons des équations des positions horizontale et verticale en fonction du temps:
$
  cases(
    x = x_i + v_x_i t & = 0 + v_i cos(theta) t & = v_i cos(theta) t,
    y = y_i + v_y_i t + 1/2 a t^2 & = 0 + v_i sin(theta) t + 1/2 (-9.81) t^2 &= v_i sin(theta) t - 9.81/2 t^2
  )
$
Il est possible d'exprimer $t$ en fonction de $x$.
On divise chaque côté par $v_i cos(theta)$:
$
  x / (v_i cos(theta)) = (v_i cos(theta) t )/ (v_i cos(theta)) \
  t = x / (v_i cos(theta))
$
On remplace ensuite $t$ par cette expression dans l'équation de $y$:
$
  y = v_i sin(theta) (x / (v_i cos(theta))) + (-9.81)/2 (x / (v_i cos(theta)))^2 \
  y = (sin(theta) x) / cos(theta) + (-9.81 x^2) / (2 v_i^2 cos^2(theta))\
  y = tan(theta) x + (-9.81) / (2 v_i^2 cos^2(theta)) x^2
$

Ce qu'il faut remarquer, c'est que l'équation est de la forme $y = A x^2 + B x$.
Il s'agit de l'équation d'une parabole.
En somme, il est important de retenir que la chute libre dépend de la position initiale, de la vitesse d'éjection et de son angle, et que la trajectoire décrit une parabole.

#interesting-note[
  *À retenir*

  Lorsqu'un système n'est soumis qu'à son poids (cas de la chute libre), son accélération est celle de la gravité, soit une accélération verticale, dirigée vers le bas (centre de la Terre) et de norme #qty[9.81][m / s^2].

  L'accélération de l'objet est indépendante de sa masse et de sa forme.
  C'est un mouvement uniformément accéléré selon l'axe vertical et uniforme (vitesse constante) selon l'axe horizontal.
  Enfin, si l'on connait les paramètres d'éjection, on peut calculer la position à tout instant; la trajectoire obtenue est parabolique.
]

== Performance des projectiles
La performance d'un projectile peut être de natures diverses: distance horizontale, distance verticale, vitesse, temps passé en suspension, précision ou encore un critère mixte.

Dans certains sports, comme le saut en longueur et le lancer du poids, la performance correspond à la *distance maximale*.
Il est assez facile d'améliorer la performance des élèves simplement en travaillant la position au moment de l'éjection, que ce soit par la prise de marque en saut en longueur ou par une extension maximale de tout le corps.
L'angle d'éjection a également beaucoup d'importance.
Si, en théorie, l'angle optimal se situe entre $40$ et $45$ degrés, les angles utilisés en saut en longueur varient entre $18$ et $24$ degrés.
Au lancer du poids, l'optimum théorique est proche de $40$ à $42$ degrés, mais les athlètes lâchent plutôt vers $35$ à $38$ degrés (@vid:shot-put-optimal-angle).

#video-figure(
  caption: [Angle optimal au lancer du poids.],
  url: "https://www.youtube.com/shorts/f5T1OJ3IdeA",
)<vid:shot-put-optimal-angle>

En saut en hauteur et en saut à la perche, les athlètes cherchent à atteindre la plus grande *hauteur*.
Les facteurs les plus importants sont la vitesse verticale d'éjection et la hauteur initiale.
Dans les activités acrobatiques, on cherche à maximiser la *durée de vol* afin d'effectuer le maximum de saltos vrillés.
Ce paramètre dépend principalement de la vitesse verticale.
Enfin, dans de nombreux sports, on recherche un compromis entre la vitesse et la précision, comme au tennis, lors des passes au basketball ou au football, lors d'un lancer au baseball, etc.
La précision est définie par les règles du jeu alors que la vitesse permet de prendre un avantage temporel sur l'adversaire.
Voici un exemple illustré de l'effet des paramètres d'éjection sur la performance au lancer du poids.

=== Position initiale
La position verticale peut être améliorée en lâchant le poids en fin d'extension des membres inférieurs (en étant sur la pointe des pieds) et supérieurs.
La position horizontale peut être modifiée en plaçant le pied contre le butoir.
Ces deux paramètres améliorent directement la performance (@fig:shot-put-initial-position-effect).
Chaque centimètre gagné horizontalement s'ajoute tel quel à la portée; un gain de hauteur l'améliore un peu moins que proportionnellement (lâcher #qty[0.2][m] plus haut ajoute environ #qty[0.18][m] à la portée).

#figure(
  scaled-include(path("media/lancer-position-initiale.typ"), width: 100%),
  caption: [Effet de la position initiale sur la performance au lancer du poids (lancer de référence : #qty[12][m / s], 40°, lâché à #qty[2.2][m] de haut au niveau du butoir).],
)<fig:shot-put-initial-position-effect>

=== Vitesse et angle d'éjection
La vitesse est le paramètre qui améliore le plus la performance (@fig:shot-put-speed-angle-effect); toutefois, il faut à la fois de la coordination et de la force pour pouvoir accélérer le poids à partir de l'arrêt.
Comme le poids a la vitesse de la main, qui est la somme de la vitesse du tronc et de la vitesse de la main par rapport au tronc, il ne faut pas négliger la technique pour donner au corps une grande vitesse.
L'angle d'éjection est également important.
Comme nous l'avons vu, l'angle optimal pour le lancer du poids est inférieur à $45$ degrés (@vid:shot-put-release-angle-animation).

#figure(
  scaled-include(path("media/lancer-vitesse-angle.typ"), width: 100%),
  caption: [
    Effet de la vitesse et de l'angle de lâcher sur la performance au lancer du poids (même lancer de référence).
    Un écart de #qty[1][m / s] change la performance de plus de #qty[2][m], alors qu'un écart de 5° autour de 40° ne la change que de 10 à 30 cm.
  ],
)<fig:shot-put-speed-angle-effect>

#video-figure(
  caption: [Animation sur l'effet de l'angle.],
  url: "https://www.youtube.com/shorts/IhDTvF1GU_Y",
)<vid:shot-put-release-angle-animation>
