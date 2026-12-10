#import "../../common/lib.typ": *
#import "media/abduction-bras-donnees.typ": abduction-positions, abduction-time

= Cinétique en translation
#learning-objectives((
  "Comprendre la relation entre impulsion et quantité de mouvement",
  "Calculer la variation de vitesse à partir des forces",
  "Calculer la quantité totale de mouvement",
))


== Résumé des paramètres cinétiques
Le @tab:kinetic-parameters-summary résume les paramètres cinématiques, inertiels et cinétiques en translation et en rotation.
#{
  show table.cell: it => if it.x == 0 { strong[#it] } else { it }

  [#figure(
    caption: [Les paramètres cinétiques sont obtenus à partir des entités cinématiques et inertielles.],
    align(center)[#table(
      columns: 3,
      align: horizon,
      [], [Translation], [Rotation],

      table.cell(rowspan: 2)[Cinématique],
      [vitesse linéaire ($arrow(v)$) *$[#unit[m/s]]$*],
      [vitesse angulaire ($arrow(omega)$) $[#unit[rad / s]]$ ],
      [accélération linéaire ($arrow(a)$) *$[#unit[m/s^2]]$*],
      [accélération angulaire ($arrow(alpha)$) $[#unit[rad / s^2]]$ ],

      [Inertie],
      [masse ($m$) *$[#unit[kg]]$*],
      [moment d'inertie ($I$) $[#unit[kg m^2]]$ ],

      table.cell(rowspan: 2)[Cinétique],
      [quantité de mouvement \ $arrow(p) = m arrow(v)$ *$[#unit[kg m / s]]$*],
      [#moment-cinetique.name#footnote[Les termes _quantité de rotation_ ($arrow(q)$) et _moment cinétique_ ($arrow(sigma)$) sont tous deux acceptés; dans ce recueil de notes, nous utilisons le terme _#(moment-cinetique.name)_.] \ $arrow(#moment-cinetique.symbol) = I arrow(omega)$ *$[#unit[kg m^2 / s]]$*],
      [quantité d'accélération \ *$[#unit[kg m / s^2]]$*],
      [moment dynamique \ $arrow(delta) = I arrow(alpha)$ *$[#unit[kg m^2 / s^2]]$*],
    )],
  )<tab:kinetic-parameters-summary>]
}

== Impulsion en translation
=== Impulsion élémentaire
La force est un vecteur caractérisé par sa direction, son sens et sa norme.
Des outils appelés plateformes de force permettent de mesurer la force d'action d'une personne sur le sol (@vid:force-platform-measurement).
La plateforme mesure cette force pour les trois directions de l'espace et à des fréquences très élevées: #eg, #qty[1000][Hz] ($1000$ valeurs de force par seconde).

#video-figure(
  caption: [Plateforme de force (anglais).],
  url: "https://www.youtube.com/watch?v=-1CqNEMj_iU",
)<vid:force-platform-measurement>

Comme les composantes de la force ($F_x$, $F_y$ et $F_z$) sont connues, la norme et la direction de la force peuvent être calculées en utilisant respectivement le théorème de Pythagore et l'arc tangente.

#interesting-note[
  Calculer la norme et la direction de la force $F$ dans le plan $x O y$ (@fig:force-components-5n-example).

  #figure(
    scaled-include(path("media/composantes-force.typ"), width: 75%),
    caption: [Vecteur force de norme #qty[5][N] orienté à #to-degree(36.9).],
  )<fig:force-components-5n-example>

  #{
    set strong(delta: 0) // `strong` no longer bolds
    set table(fill: none) // no header colour

    align(center, table(columns: 2, gutter: 1em)[
      $
        norm(arrow(F))^2 = F_x^2 + F_y^2\
        norm(arrow(F)) = sqrt(4^2 + 3^2) = sqrt(25) = 5
      $
    ][
      $
        tan(theta) = frac(style: "horizontal", "opp", "adj") \
        theta = tan^(-1)(frac(style: "horizontal", 3, 4)) \
        theta approx #qty[0.6435][rad] approx #to-degree(36.9)
      $
    ])
  }
  $
    F = 5 "à" #to-degree(36.9)
  $
]

Selon le principe fondamental de la dynamique, l'accélération subie par un corps de masse $m$ dans un référentiel galiléen est proportionnelle à la résultante des forces qu'il subit, et inversement proportionnelle à sa masse: $sum_k arrow(F)_k = m arrow(a)$.
Comme il s'agit d'une égalité vectorielle, l'accélération a la même direction et le même sens que la résultante des forces.
En cinématique, l'accélération est une grandeur vectorielle qui indique, pour un mouvement, si sa vitesse est constante, croissante ou décroissante.
L'accélération moyenne est la variation de vitesse ($Delta v$) divisée par le temps écoulé ($Delta t$) pour changer cette vitesse: $overline(a) = (Delta v) / (Delta t)$ (voir @sec:acceleration-lineaire).
En substituant cette expression dans l'équation du principe fondamental de la dynamique, nous obtenons:
$
  sum_k arrow(F)_k = m (Delta arrow(v)) / (Delta t).
$
Dans l'exemple simple d'un athlète en contact avec le sol, la somme des forces extérieures sera la force de réaction du sol sur l'athlète plus le poids de l'athlète.

Une #link("https://fr.wikipedia.org/wiki/Force_%28physique%29")[force] est toujours appliquée sur une durée.
Le produit d'une force par son temps d'application est appelé *impulsion*.
Le terme _impulsion_ ne caractérise donc pas la phase de contact lors d'un saut, mais une grandeur mécanique définie par l'équation $F Delta t$.
En réorganisant l'équation précédente, c'est-à-dire en faisant passer $Delta t$ de l'autre côté,$ sum_k arrow(F)_k Delta t = m Delta arrow(v), $on retrouve l'impulsion ($F Delta t$).
En outre, le produit de la masse par la vitesse ($m arrow(v)$) est appelé #link("https://fr.wikipedia.org/wiki/Quantit%C3%A9_de_mouvement")[*quantité de mouvement*].
L'expression se lit donc:
#quote[L'impulsion de la somme des forces extérieures est égale à la variation de quantité de mouvement.]
La variation de vitesse peut tout autant s'écrire comme la vitesse finale moins la vitesse initiale: $sum_k arrow(F)_k Delta t = m Delta v = m (arrow(v)_f - arrow(v)_i)$.
Il est donc possible de calculer la variation de quantité de mouvement en mesurant la force externe.
À l'inverse, une variation de quantité de mouvement nécessite la création d'une force.

#figure(
  scaled-include(path("media/impulsion-force.typ"), width: 50%),
  caption: [Impulsion d'une force.],
)<fig:impulse>

Calculer une impulsion revient à calculer l'aire sous la courbe de la force exprimée par rapport au temps.
Les aires peuvent être positives si elles sont au-dessus de l'axe du temps et négatives si elles sont en dessous.
En observant des courbes de force, il est possible d'estimer la variation de quantité de mouvement.
Dans le premier exemple (@fig:signed-impulses-zero-positive A), la force montre une impulsion positive suivie d'une impulsion négative.
L'impulsion (l'aire) totale est nulle: cela signifie que la vitesse initiale et la vitesse finale sont identiques et qu'il n'y a pas eu de variation de quantité de mouvement entre le début et la fin du mouvement.
Cela *ne* veut *pas* dire qu'il n'y a pas eu de déplacement entre le début et la fin.

#interesting-note[
  Illustrons cette impulsion par un mouvement: un sujet se relève depuis une position de squat.
  Au début du mouvement, il n'a pas de vitesse ($v_i = #qty[0][m/s]$); il y a ensuite une accélération vers le haut (force positive), suivie d'une décélération pour finir en position debout immobile ($v_f = #qty[0][m/s]$).
  La variation de vitesse est bien nulle, et pourtant la personne a bougé.
  Le second exemple d'impulsion montre quant à lui une variation positive de la quantité de mouvement; l'aire globale est positive.
  La personne a augmenté sa vitesse.


  #figure(
    scaled-include(path("media/impulsions-signees.typ"), width: 90%),
    caption: [Somme des forces au cours du temps avec impulsion nulle (A) et impulsion positive (B).],
  )<fig:signed-impulses-zero-positive>
]

=== Impulsion totale
Les impulsions réelles ne ressemblent pas à un rectangle comme montré à la @fig:impulse mais présentent des variations complexes au cours du temps.
Si la plateforme de force mesure cette force de contact au cours du temps, il faut ensuite pouvoir en calculer l'aire.
L'aire peut être estimée par plusieurs aires élémentaires (#eg, les rectangles bleus sur la @fig:trapeze-approximation B).
Plus les *aires élémentaires* sont petites, plus le calcul de l'aire totale sera précis.
Il faut donc enregistrer la force à des fréquences élevées (#eg, #qty[1000][Hz]).
Une autre forme géométrique simple pour les aires élémentaires est le #link("https://fr.wikipedia.org/wiki/Trapeze")[trapèze] (surfaces vertes sur la @fig:trapeze-approximation C).

#figure(
  scaled-include(path("media/aires-elementaires.typ"), width: 95%),
  caption: [Aire sous la courbe (A) et son approximation par des rectangles (B) ou des trapèzes (C).],
)<fig:trapeze-approximation>


Pour calculer l'aire d'un trapèze, il faut deux valeurs de forces $F_k$ et $F_(k+1)$.
Ce calcul revient à calculer l'aire d'un rectangle qui aurait pour hauteur la moyenne de la force entre $F_k$ et $F_(k+1)$:
$ "Aire élémentaire à" t_k = A_k = (F_k + F_(k+1))/2 times (t_(k+1) - t_k). $
L'impulsion totale se définit alors comme la somme des impulsions élémentaires (rectangles ou trapèzes):
$
  A = sum_(k=0)^(T-1) (F_k + F_(k+1))/2 times (t_(k+1) - t_k).
$

#interesting-note[
  Par exemple, si vous avez mesuré la somme des forces externes consignée dans le @tab:impulse-calculation-from-force-data, il est possible de calculer l'impulsion et la variation de vitesse.
  Les instants #qty[0.03][s] à #qty[0.08][s] sont écrits en filigrane pour vous permettre de compléter le tableau en exercice.

  #{
    let hide(body) = table.cell()[#text(
      fill: palette.neutral.line.lighten(50%),
      body,
    )]

    set math.frac(style: "horizontal")

    [#figure(
      caption: [Exemple de calcul d'une impulsion à partir des données de force.],
      align(center)[#block(fill: white, table(
          columns: 5,
          [Temps \ [#unit[s]]],
          [Force \ [#unit[N]]],
          [$Delta t_k$ \ $t_(k + 1) - t_k$],
          [#set math.frac(style: "vertical")
            $ (F_k + F_(k+1))/2 $],
          [Impulsion \ [#unit[N s]]],

          [$0.00$], [$0$], [$0.01-0.00 = 0.01$], [$(0+40) / 2 = 20$], [$0.2$],
          [$0.01$], [$40$], [$0.02-0.01 = 0.01$], [$(40+60) / 2 = 50$], [$0.5$],
          [$0.02$],
          [$60$],
          [$0.03-0.02 = 0.01$],
          [$(60+120) / 2 = 90$],
          [$0.9$],

          [$0.03$],
          [$120$],
          hide[$0.04-0.03 = 0.01$],
          hide[$(120+150) / 2 = 135$],
          hide[$1.35$],

          [$0.04$],
          [$150$],
          hide[$0.05-0.04 = 0.01$],
          hide[$(150+200) / 2 = 175$],
          hide[$1.75$],

          [$0.05$],
          [$200$],
          hide[$0.06-0.05 = 0.01$],
          hide[$(200+130) / 2 = 165$],
          hide[$1.65$],

          [$0.06$],
          [$130$],
          hide[$0.07-0.06 = 0.01$],
          hide[$(130+140) / 2 = 135$],
          hide[$1.35$],

          [$0.07$],
          [$140$],
          hide[$0.08-0.07 = 0.01$],
          hide[$(140+130) / 2 = 135$],
          hide[$1.35$],

          [$0.08$],
          [$130$],
          hide[$0.09-0.08 = 0.01$],
          hide[$(130+50) / 2 = 90$],
          hide[$0.9$],

          [$0.09$], [$50$], [$0.10-0.09 = 0.01$], [$(0+50) / 2 = 25$], [$0.25$],

          [$0.10$], [$0$], [---], [---], [---],

          table.cell(
            fill: interesting-note-background-color,
            stroke: (left: 0pt, bottom: 0pt),
            colspan: 3,
          )[],
          table.cell(
            fill: interesting-note-background-color,
            stroke: (left: 0pt, bottom: 0pt),
            align: right,
          )[*Impulsion totale*],
          [*$10.2$*],
        ))
      ],
    )<tab:impulse-calculation-from-force-data>]
  }

  Si l'athlète a une masse de #qty[70][kg], sachant que l'impulsion est égale à la variation de la quantité de mouvement ($Delta arrow(p)$), sa variation de vitesse sera de:
  $
    Delta arrow(p) = m Delta arrow(v) \
    Delta arrow(v) = (Delta arrow(p)) / m \
    Delta arrow(v) = 10.2 / 70 approx #qty[0.146][m/s].
  $
  L'unité d'une impulsion est le #unit[N s], puisqu'il s'agit du produit de la force par le temps.
  Or, la force est aussi une quantité d'accélération, c'est-à-dire le produit de la masse par l'accélération qui s'exprime en #unit[kg m / s^2].
  En multipliant la force par le temps, on retombe également sur l'unité de la quantité de mouvement, #unit[kg m / s], soit le produit de la masse par la vitesse.
]

=== Saut vertical
Il est donc possible, uniquement à partir de la mesure de la force, de calculer la variation de vitesse, voire la vitesse finale si l'on connait la vitesse initiale.
En saut vertical, par exemple, deux athlètes de même masse peuvent obtenir la même performance, c'est-à-dire la même vitesse de décollage ou encore la même élévation du centre de masse, avec des techniques très différentes.
Un sportif peut partir avec les genoux très fléchis et réaliser une extension de toute la chaine du membre inférieur, alors qu'un autre atteindra la même performance grâce à une courte impulsion produite uniquement par une flexion plantaire.

#interesting-note[
  Deux sportifs réalisent un saut vertical.
  Ils partent avec une vitesse nulle et pèsent #qty[70][kg].
  Le premier athlète exerce sur le sol une force verticale moyenne de #qty[1336][N] sur une durée d'impulsion de #qty[300][ms] (#qty[0.300][s]).
  Le second athlète a une impulsion plus brève (#qty[130][ms]) mais applique une force moyenne de #qty[2186][N].
  Quelles sont les vitesses verticales d'éjection des deux sportifs? (prendre $g = #qty[9.8][m / s^2]$)

  Pour connaitre la variation de vitesse du centre de masse au moment du décollage, il faut considérer l'impulsion de la somme des forces extérieures.
  Les forces extérieures appliquées au système sont le poids ($arrow(W)$) du sujet \[force verticale dirigée vers le bas (négative) d'intensité $arrow(W) = m arrow(g) = 70 times 9.8 = #qty[686][N]$\] et la force de réaction du sol sur l'athlète \[force verticale dirigée vers le haut (positive) d'intensité moyenne #qty[1336][N] ou #qty[2186][N]\] (@fig:vertical-jump-external-forces).
  La somme des forces donne alors pour le premier athlète $1336 - 686 = #qty[650][N]$ et $2186 - 686 = #qty[1500][N]$ pour le second.

  #figure(
    scaled-include(path("media/forces-saut-vertical.typ"), width: 60%),
    caption: [Forces appliquées à l'athlète.],
  )<fig:vertical-jump-external-forces>

  L'impulsion est alors calculée comme la force résultante moyenne multipliée par la durée de son application, soit $650 times 0.3 = #qty[195][N s] "et" 1500 times 0.13 = #qty[195][N s]$.
  On remarque dès à présent que la variation de vitesse des deux sportifs sera identique (@fig:vertical-jump-equivalent-impulses).
  L'étape suivante consiste à estimer la vitesse au décollage: $arrow(F) Delta t = m Delta arrow(v) = #qty[195][N s]$.
  La variation de vitesse s'exprime comme l'impulsion divisée par la masse:
  $Delta arrow(v) = (Delta arrow(p)) / m = 195 / 70 approx #qty[2.786][m /s]$.
  Comme la vitesse avant d'entamer l'impulsion est nulle ($arrow(v)_i = 0$), la vitesse finale au décollage sera de: $Delta arrow(v) = arrow(v)_f - arrow(v)_i = 2.786 - 0 = #qty[2.786][m /s]$.

  #figure(
    scaled-include(path("media/impulsions-equivalentes.typ"), width: 80%),
    caption: [Deux impulsions apportant la même variation de vitesse.],
  )<fig:vertical-jump-equivalent-impulses>

]

#interesting-note[
  *À retenir*
  Pour augmenter l'impulsion et par conséquent la variation de vitesse, il faut augmenter la force appliquée (#eg, en faisant de la musculation pour améliorer la force maximale ou en mobilisant les segments libres) et/ou augmenter le temps d'application de cette force (#eg, trouver des techniques pour rester en contact avec l'environnement).
]


=== Préappel au saut en longueur
La vitesse de la course d'élan en saut en longueur à l'approche de la planche avoisine les #qty[10][m / s] (@vid:long-jump-men-world-record).
À cette vitesse, la durée de chaque appui est très courte, ce qui rend difficile la création d'une vitesse verticale, paramètre déterminant de la performance en saut en longueur.
Le préappel a pour objectif de préparer l'appel en abaissant le centre de masse (@fig:long-jump-penultimate-step-lowering).

#video-figure(
  caption: [Record du monde de saut en longueur chez les hommes.],
  url: "https://www.youtube.com/watch?v=9N7qMqx9rNs",
)<vid:long-jump-men-world-record>

Si l'athlète ralentit légèrement durant cette phase, il arrivera sur la planche avec la jambe d'appel plus fléchie.
Il aura ainsi plus de temps pour créer une force verticale, et donc augmenter son impulsion et par conséquent sa performance.
Comme la durée reste très courte, la force verticale doit être très intense et tous les segments doivent être coordonnés pour créer l'accélération vers le haut.
Pour simplifier, la course d'élan a pour objectif d'avoir une vitesse horizontale importante alors que l'athlète s'organise durant le préappel et l'appel pour créer la vitesse verticale.
Il en résulte un angle d'éjection d'environ #to-degree(20).

#figure(
  scaled-include(path("media/saut-longueur-pre-appel.typ"), width: 100%),
  caption: [Abaissement du corps lors du préappel en saut en longueur.],
)<fig:long-jump-penultimate-step-lowering>

#interesting-note[
  Le record du monde de saut en longueur, mesuré comme la distance la plus courte entre la planche d'appel et les marques dans le sable, est détenu par Mike Powell (États-Unis) chez les hommes avec #qty[8.95][m] en 1991, et par Galina Chistyakova (Union soviétique) chez les femmes avec #qty[7.52][m] en 1988.
]

== Contributions segmentaires
=== Quantités de mouvement et d'accélération
L'expression de la position du centre de masse avait mis en évidence que chaque segment contribue en fonction de sa masse et de sa position: $ m arrow(O G)= sum_(k=1)^n m_k arrow(O G_k). $
Le centre de masse est donc un point mobile.
Si on dérive cette expression pour obtenir le produit de la masse par la vitesse du centre de masse, en d'autres termes la quantité de mouvement du corps, nous obtenons l'expression suivante:$ m arrow(v)= sum_(k=1)^n m_k arrow(v)_k, $
qui se lit
#quote[la quantité de mouvement du corps, ou résultante cinétique, est égale à la somme des quantités de mouvement de chacun des segments.]
Une fois de plus, on remarque que chaque segment contribue en fonction de sa masse et de la vitesse de son centre de masse.
Par exemple, si je réalise un squat jump sans ou avec les bras, la performance sera différente, car lorsque j'utilise mes bras, ceux-ci apportent une quantité de mouvement supplémentaire qui améliore la performance.
Dans de nombreuses activités, la vitesse peut être augmentée juste en utilisant les segments libres: #eg, lancer les bras pour sauter, lancer le genou vers le haut lors d'un saut sur une jambe, lancer ses bras vers l'avant lors de la course.
Comme le tronc représente près de $50%$ de la masse totale, il est important de donner des consignes sur son mouvement et sa vitesse, qui conditionnent grandement la performance des mouvements en translation.

Il en est de même pour les quantités d'accélération, produits de la masse par l'accélération; la quantité d'accélération du corps (ou la somme des forces extérieures d'après le principe fondamental de la dynamique) est égale à la somme des quantités d'accélération segmentaires:$ m arrow(a)= sum_(k=1)^n m_k arrow(a)_k. $

L'analyse de la phase d'impulsion d'un saut vertical permet d'illustrer la résultante cinétique (@fig:squat-jump-impulse-kinogram).
Le modèle choisi ici est simplifié; l'athlète est modélisé par les pieds, les jambes, les cuisses et le complexe tronc-tête-membres supérieurs.
Le mouvement est analysé dans le plan sagittal et considéré comme symétrique --- les segments à gauche et à droite sont considérés comme un seul corps (#eg, jambes \= jambe droite + jambe gauche).
Dans le cas d'une application numérique d'un tel exercice, il ne faut pas oublier que l'athlète a toutefois deux cuisses, deux jambes, etc.
Par exemple, le segment cuisses représente $2 times 10%$ de la masse totale, soit #qty[14][kg] pour un sujet de #qty[70][kg].
Rappelons que la somme des masses segmentaires doit toujours donner la masse totale du sujet et que, dans le cas d'un modèle proportionnel, la somme des masses relatives est égale à $1$ ou $100%$.
La résultante cinétique ou quantité de mouvement d'un système multicorps est la somme pour tous les segments du produit de la masse du segment par la vitesse de son centre de masse.
Cette somme est égale au produit de la masse totale du système par la vitesse de son centre de masse.

L'analyse cinématographique du mouvement en deux ou trois dimensions donne la position des articulations au cours du temps.
En associant ces données à un modèle anthropométrique, la position des centres de masse de chacun des segments est obtenue.
Par exemple, le modèle proportionnel de Winter (1990) place les centres de masse segmentaires le long du segment, défini par ses articulations proximale et distale, à une distance qui correspond à un pourcentage donné de la longueur du segment (voir @sec:modeles-anthrometriques).
Une fois la position des centres de masse segmentaires connue au cours du temps, il est possible de calculer leur vitesse en utilisant une technique de différences finies:
$
  v_k = (r_(k+1) - r_(k-1)) / (t_(k+1) - t_(k-1)).
$


Pour connaitre la quantité de mouvement de chaque segment ($arrow(p)_k$), il suffit de multiplier la masse du segment ($m_k$) par la vitesse de son centre de masse ($arrow(v)_k$).
La quantité de mouvement, grandeur vectorielle, est le produit d'un scalaire positif (la masse) par un vecteur vitesse.
Elle aura de ce fait la même direction et le même sens que le vecteur vitesse.
Seule sa norme est différente.
La résultante cinétique est finalement la somme de ces vecteurs quantités de mouvement ($p = sum_(k=1)^n p_k$).
Comme le tronc a une masse importante (près de $50%$ de la masse du corps), la quantité de mouvement du tronc est souvent importante dans les mouvements sportifs.
D'un point de vue graphique, la somme de vecteurs se représente en plaçant les vecteurs bout à bout (@fig:kinetic-resultant-graphical-sum).
Le vecteur résultant part de l'origine du premier vecteur pour se terminer à l'extrémité du dernier.
La résultante cinétique, ou quantité de mouvement totale du système, s'applique au centre de masse.

#figure(
  scaled-include(path("media/kinogramme-squat-jump.typ"), width: 90%),
  caption: [Kinogramme de la phase d'impulsion d'un squat jump ($t_i$ est le temps initial et $t_f$ le temps final).],
)<fig:squat-jump-impulse-kinogram>

#figure(
  scaled-include(path("media/resultante-cinetique.typ"), width: 100%),
  caption: [Construction graphique de la résultante cinétique.],
)<fig:kinetic-resultant-graphical-sum>

Nous allons à présent travailler à partir d'un exemple sur les quantités d'accélération.
Nous avons vu que tout segment contribue par son accélération à l'accélération du centre de masse en fonction de sa masse.
Par conséquent, toute accélération d'un segment s'accompagne nécessairement d'une modification des forces extérieures.
Le mouvement choisi sollicite uniquement les bras dans un mouvement d'abduction de #to-degree(180) en #qty[1][s] (@vid:arm-abduction-dynamics).

#video-figure(
  caption: [Dynamique (cinématique et force) d'une abduction des bras (animation au ralenti; durée réelle du mouvement: 1 s).],
  url: "https://youtube.com/shorts/ap4WFUgaaWU",
)<vid:arm-abduction-dynamics>


#interesting-note[
  Exercice:

  - Quel est le plan du mouvement?
  - Décrire le mouvement (articulations, mouvements articulaires, axe de rotation)
  - Quelles sont les forces externes?
  - Par simple observation:
    - Quelle est la vitesse initiale? Et la vitesse finale?
    - Quelle est la variation totale de vitesse? Et l'impulsion des forces extérieures?
    - Dans quelle direction et dans quel sens se déplace le centre de masse?
    - Quelle composante de la force de réaction va être affectée?
    - Remplir le tableau en sachant que le sujet pèse #qty[64][kg].
      On utilise le modèle anthropométrique de Winter (voir @table:winter): un membre supérieur représente $5%$ de la masse totale.

  Le mouvement, réalisé par un sujet de #qty[64][kg], est analysé dans le plan frontal; il s'agit d'une abduction des bras depuis la position anatomique de référence.
  Cette rotation d'axe antéropostérieur se produit au niveau de l'articulation de l'épaule.
  D'un point de vue anatomique, ce mouvement sollicite les articulations glénohumérale, scapulothoracique et sternoclaviculaire.
  Les forces externes appliquées au système "sujet" sont son poids ($arrow(W)$) et la force de réaction du sol ($arrow(R)$).
  Les vitesses à l'instant initial ($v_i = #qty[0][m / s]$) et à l'instant final sont nulles ($v_f = #qty[0][m / s]$).
  La variation de vitesse entre le début et la fin est par conséquent nulle ($Delta v = #qty[0][m / s]$) de même que l'impulsion totale de la résultante des forces ($Delta arrow(p) = #qty[0][N s]$).
  Comme les bras se déplacent vers le haut, le centre de masse se déplace vers le haut selon l'axe vertical, en fonction de la position des centres de masse des membres supérieurs et de leur masse relative.
  Comme les bras sont sans mouvement au début et à la fin, ce mouvement d'abduction demande des accélérations positives puis négatives pour initier puis freiner le mouvement.
  En raison des accélérations des membres supérieurs dans le plan frontal, la composante verticale de la réaction du sol va être modifiée en fonction des masses accélérées (principe fondamental de la dynamique).

  La vitesse et l'accélération se calculent par différences finies, c'est-à-dire en utilisant l'image avant ($k-1$) et l'image après ($k+1$).
  Il faut ensuite calculer la masse des membres supérieurs ($"MS"$) en utilisant le modèle anthropométrique pour un sujet de masse $m = #qty[64][kg]$:
  $
    m_"MS" = 64 times 5% times 2 = #qty[6.4][kg].
  $
  La quantité d'accélération du corps est la somme des quantités d'accélération segmentaires:
  $ m arrow(a)= sum_(k=1)^n m_k arrow(a)_k. $
  Dans cet exercice, seuls les membres supérieurs sont en mouvement; le reste du corps a une accélération nulle ($arrow(a)_k = 0$).
  De ce fait, la somme des forces extérieures est égale à la quantité d'accélération des membres supérieurs:
  $
    sum_j arrow(F)_j = m arrow(a) = sum_(k=1)^n m_k arrow(a)_k = m_"MS" times arrow(a)_"MS" + arrow(0) \
    sum_j arrow(F)_j = m_"MS" times arrow(a)_"MS".
  $

  La résultante des forces ($sum_j F_j$) étant la somme du poids ($arrow(W)$) et de la réaction du sol ($arrow(R)$), nous pouvons écrire:
  $ arrow(W) + arrow(R) = m_"MS" arrow(a)_"MS". $
  Pour obtenir l'intensité de la réaction du sol, le poids peut être soustrait des deux côtés de l'équation, puis remplacé par son expression ($arrow(W) = m arrow(g)$, où $m$ est la masse du corps et $g$ vaut $9.8$):
  $
    arrow(R)=m_"MS" times arrow(a)_"MS" - arrow(W) \
    arrow(R)=m_"MS" times arrow(a)_"MS" - m arrow(g)
  $

  Vous pouvez utiliser le @tab:raising-arms pour vous exercer.
  #[
    #show figure: set block(breakable: true)

    #figure(
      caption: [
        Tableau de calcul pour l'exercice sur l'abduction des bras.
        La colonne $"CM"_"MS"_y$ représente une mesure faite à partir d'une caméra.
      ],
      align(center)[#block(fill: white, table(
          columns: 6,
          fill: (x, y) => if x <= 2 or y == 0 { table-header-color },
          [Image],
          [Instant \ $[#unit[s]]$],
          [$"CM"_"MS"_y$ \ $[#unit[m]]$],
          [$v_"MS"$ \ $[#unit[m / s]]$],
          [$a_"MS"$ \ $[#unit[m / s^2]]$],
          [$m_"MS" times a_"MS"$],

          // Lignes générées à partir des données partagées avec les graphiques
          ..abduction-positions
            .enumerate()
            .map(((k, position)) => (
              [#(k + 1)],
              [#abduction-time(k)],
              [#position],
              [],
              [],
              [],
            ))
            .flatten(),
        ))
      ],
    )<tab:raising-arms>
  ]

  En traçant les autres colonnes en fonction du temps, vous obtenez (@fig:arm-abduction-kinematics-graphs):
  #figure(
    scaled-include(path("media/abduction-bras-graphiques.typ"), width: 90%),
    caption: [Cinématique (position, vitesse, accélération) du centre de masse des membres supérieurs et, en bas à droite, leur quantité d'accélération.],
  )<fig:arm-abduction-kinematics-graphs>
]
