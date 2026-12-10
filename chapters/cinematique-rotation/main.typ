#import "../../common/lib.typ": *



= Cinématique en rotation
#learning-objectives((
  "Calculer des déplacements, des vitesses et des accélérations angulaires",
  "Utiliser la technique des différences finies",
  "Établir le lien entre rotation et translation",
))

#see-handbook[Chapitre 7]

== Rotation
Dans le langage courant, la rotation se mesure en degrés, en tours ou en révolutions par minute.
En biomécanique, il est préférable d'effectuer les calculs en radians; une fois le résultat obtenu, on peut le convertir dans une unité plus courante afin de mieux se représenter le phénomène.

En sachant que #qty[1][tour] représente #to-degree(360) ou $2 pi #unit[rad] "ou" #unit[radians]$ ($pi approx 3.1416$), il est possible, par un produit en croix, de convertir tout angle d'une unité à une autre.

#interesting-note[
  Par exemple, une rotation de #to-degree(30) équivaut à $30/360 times 2 pi = pi / 6 approx #qty[0.52][rad]$.

  En utilisant le produit en croix (@fig:cross-multiplication-angle), on écrit: $360 x = 2 pi times 30$; en divisant des deux côtés par $360$, on obtient $x = 2 pi times 30 / 360$.

  // Produit en croix : les cases en diagonale (même couleur) se multiplient
  #figure(caption: [Produit en croix.], kind: image)[
    #grid(
      columns: 2,
      column-gutter: 2em,
      align: horizon,
      table(
        columns: (5em, 5em),
        align: center + horizon,
        inset: 10pt,
        stroke: 1pt + palette.neutral.line,
        fill: (x, y) => if calc.odd(x + y) { palette.gold.fill } else {
          palette.blue.fill
        },
        table.cell(colspan: 2, inset: 0pt)[],
        // première ligne vide : pas d'en-tête en gras
        text(fill: palette.gold.text)[#to-degree(360)],
        text(fill: palette.blue.text)[$2 pi$],
        text(fill: palette.blue.text)[#to-degree(30)],
        text(fill: palette.gold.text)[$x$],
      ),
      $
        #text(fill: palette.gold.text)[$360 times x$] = #text(fill: palette.blue.text)[$2 pi times 30$]
      $,
    )
  ]<fig:cross-multiplication-angle>
]

Pour savoir si une rotation est positive ou négative, on s'en remet toujours au repère (voir @fig:orthonormal-reference-frame).
Sur la @fig:gymnastic-rotation, le gymnaste tourne dans le sens direct (de $x$ vers $y$) autour de la barre fixe d'un angle de #to-degree(120).
C'est une rotation de $+#to-degree(120)$ selon l'axe $O_z$.
_Pouvez-vous calculer cet angle en radians?_

#figure(
  scaled-include(path("media/gymnaste-barre.typ"), width: 40%),
  caption: [Rotation d'un gymnaste à la barre fixe.],
)<fig:gymnastic-rotation>


== Vitesse et accélération angulaires
Tout comme pour les vitesses et accélérations linéaires, les dérivées de la position angulaire se calculent en utilisant une variation de rotation sur une variation de temps.
Pour les vitesses et accélérations moyennes, nous avons:

$
  overline(omega) = (Delta theta) / (Delta t) = ("Rotation finale" - "Rotation initiale") / ("Instant final" - "Instant initial")
$
et
$
  overline(alpha) = (Delta omega) / (Delta t) = ("Vitesse angulaire finale" - "Vitesse angulaire initiale") / ("Instant final" - "Instant initial")
$
où $overline(omega)$ est la vitesse angulaire moyenne et $overline(alpha)$ est l'accélération angulaire moyenne.

L'utilisation d'une caméra vidéo permet de faire de premiers calculs, car nous disposons à la fois du temps (une caméra capture un nombre défini d'images par seconde) et de l'image, ce qui permet d'estimer les positions linéaire et angulaire.

#interesting-note[
  #video-figure(
    caption: [Quadruple salto arrière au trapèze.],
    url: "https://www.youtube.com/watch?v=RyS6Z7qoXrE",
  )<vid:quadruple-backward-salto-trapeze>

  Par exemple, calculons la vitesse moyenne pour ce quadruple salto arrière (@vid:quadruple-backward-salto-trapeze).
  Il y a $18$ images espacées de #qty[0.1][s] (@fig:quadruple-salto-sequence).
  Si on considère qu'à l'image $1$, $t_i=0$ s et que la rotation est de $1/4$ de salto, la dernière image correspond à $t=#qty[1.7][s]$ avec $4$ saltos.
  La vitesse moyenne est alors $(4-0.25) / (1.7-0) = #qty[2.21][rev / s]$ ou encore #qty(quantity-separator: none)[794][#sym.degree / s] ou #qty[13.86][rad/s].

  #figure(
    scaled-include(path("media/salto-sequence.typ"), width: 100%),
    caption: [
      Séquence d'un quadruple salto arrière avec une image toutes les #qty[0.1][s].
      La vitesse en $k = 7$ se calcule à partir des images $k - 1$ et $k + 1$.
    ],
  )<fig:quadruple-salto-sequence>
]

L'avantage d'utiliser une caméra vidéo est de pouvoir calculer une vitesse moyenne pour chaque image en utilisant l'image d'avant (notée $k-1$) et l'image d'après (notée $k+1$).
Par exemple, si on s'intéresse à l'image $k=7$, on utilisera les informations de position et de temps des images $6$ (soit $7-1$) et $8$ (soit $7+1$).
Il suffit alors de calculer les vitesses et accélérations en utilisant les formules présentées auparavant:

$
  omega_k=(theta_(k+1)-theta_(k-1))/(t_(k+1)-t_(k-1))=(theta_(k+1)-theta_(k-1))/(2 Delta t) \
  alpha_k=(omega_(k+1)-omega_(k-1))/(t_(k+1)-t_(k-1))=(omega_(k+1)-omega_(k-1))/(2 Delta t)
$

où $Delta t$ correspond à la période d'acquisition, soit l'inverse de la fréquence.
Comme il faut une image avant et une image après, on ne peut pas calculer la vitesse à la première et à la dernière image; l'accélération, calculée à partir des vitesses, manque donc aux deux premières et aux deux dernières images.

#interesting-note[
  Par exemple, si on a une caméra vidéo à 25 images par seconde, la période est de $1/25 #unit[s]$, soit #qty[0.04][s].
  On peut à nouveau utiliser le produit en croix (@tab:frame-duration-25hz):

  #figure(
    caption: [Calcul de la durée d'une image pour une caméra à 25 Hz.],
    box(fill: white, align(center)[#table(
        columns: 2,
        align: (col, row) => (auto, auto).at(col),
        inset: 6pt,
        [$25$ images], [$1$ seconde],
        [$1$ image], [$x$],
      )
    ]),
  )<tab:frame-duration-25hz>
]

== Cinématique angulaire --- cinématique linéaire
#see-handbook[Chapitre 7.5]

Il existe une relation entre la cinématique angulaire et la cinématique linéaire, qui provient de l'expression de la circonférence d'un cercle en fonction de son rayon: $l = 2 pi r$.
En fait, il est possible de calculer l'arc de cercle décrit par une rotation (#ie, une variation d'angle) par $Delta d = r Delta theta$, où la rotation est exprimée en radians.
Au lieu de prendre $2 pi$, qui correspond à un tour complet, on introduit dans la formule uniquement l'arc de cercle du déplacement angulaire.
En connaissant le temps mis pour effectuer la rotation ou décrire l'arc de cercle, les vitesses angulaire et linéaire peuvent être calculées:
$
  "de" overline(v) = (Delta d) / (Delta t)"," \
  "on substitue" Delta d = r Delta theta "et" overline(omega) = (Delta theta) / (Delta t) \
  "pour obtenir" overline(v) = (r Delta theta) / (Delta t) = r overline(omega)
$

Le vecteur vitesse est tangent à la trajectoire et sa norme dépend du rayon et de la vitesse angulaire (@fig:angular-linear-velocity-relation).
Concrètement, pour augmenter la vitesse linéaire, il faut soit augmenter la vitesse de rotation, soit augmenter le rayon.
C'est pourquoi il faut avoir les bras tendus lors d'un lancer du disque pour avoir la plus grande vitesse d'éjection possible.

#figure(
  scaled-include(path("media/vitesse-angulaire-lineaire.typ"), width: 50%),
  caption: [Relation entre vitesse angulaire et vitesse linéaire.],
)<fig:angular-linear-velocity-relation>

La seconde information importante est que la vitesse linéaire est tangente à la trajectoire; ce vecteur vitesse est perpendiculaire au rayon.
Examinons les conséquences à travers le lancer du marteau.
Dans tous les lancers en rotation, il faut connaitre le moment adéquat pour lâcher le projectile afin qu'il prenne la trajectoire désirée.
Une fois lâché, le projectile suivra une trajectoire parabolique en fonction des paramètres d'éjection.

#interesting-note[
  Par exemple, après plusieurs rotations de plus en plus rapides, à quel moment [1 à 6] l'athlète doit-il lâcher le marteau pour avoir la meilleure performance (@fig:hammer-release-timing)?

  #figure(
    scaled-include(path("media/lancer-marteau.typ"), width: 55%),
    caption: [Quand faut-il lâcher le marteau pour qu'il retombe dans l'aire de réception?],
  )<fig:hammer-release-timing>
]

Comme la vitesse linéaire est tangente à la trajectoire, à l'instant du lâcher, le projectile part avec cette vitesse initiale.
L'objet va donc partir dans une direction perpendiculaire au rayon.
Au lancer du marteau (@vid:hammer-throw-rotation) ou du disque (@vid:discus-throw-rotation), il ne faut pas lâcher l'objet en 4 ou en 5, sinon le projectile terminera sa course dans la cage de sécurité ou très près d'un élève qui se trouverait à côté.
Comme la représentation des concepts mécaniques est souvent erronée chez les élèves, il faut anticiper leur comportement.
Les élèves peuvent avoir tendance à lâcher le disque trop tard et ainsi ne pas avoir la trajectoire voulue, ce qui pourrait être dangereux.
Il est donc important de travailler la maitrise des trajectoires lors des mouvements de rotation, en donnant des repères visuels (#eg, zone de chute visée), avant de rechercher la performance.
Il ne faut pas oublier que plus le mouvement de rotation est rapide (pour augmenter la performance), plus une erreur sur l'instant du lâcher aura des conséquences sur la trajectoire.
Il faut donc laisser suffisamment d'espace entre les lanceurs et les placer avec un léger décalage antéropostérieur les uns par rapport aux autres.

#video-figure(
  caption: [Lancer du marteau.],
  url: "https://www.youtube.com/watch?v=GJHAdSqCjuk",
)<vid:hammer-throw-rotation>
#video-figure(
  caption: [Lancer du disque.],
  url: "https://www.youtube.com/watch?v=Lh50gF5l0dw",
)<vid:discus-throw-rotation>

Au lancer du disque, les records sont de #qty[75.56][m] ($"masse" = #qty[2][kg]$) chez les hommes, établi par Mykolas Alekna en 2025, et de #qty[76.80][m] ($"masse" = #qty[1][kg]$) chez les femmes, établi par Gabriele Reinsch en 1988, ce qui correspond à des vitesses d'éjection supérieures à #qty[25][m / s].

Au lancer du marteau, le record masculin est de #qty[86.74][m], détenu par Yuriy Sedykh depuis 1986 ($"masse" = #qty[7.257][kg]$), et le record féminin est de #qty[82.98][m], établi par Anita Włodarczyk en 2016 ($"masse" = #qty[4][kg]$).
L'aire de réception correspond à un secteur de #to-degree(34.92).

#interesting-note[
  Par exemple, il est souvent difficile de se rendre compte de la vitesse linéaire atteinte par un système en rotation.
  Nous allons simplement montrer, à l'aide de la rotation d'une éolienne, à quel point le rayon est un facteur important.

  Le diamètre de cette éolienne est de #qty[50][m] (soit un rayon de #qty[25][m]).
  La @fig:wind-turbine-sequence provient d'une vidéo à #qty[25][Hz], où seule une image sur dix est représentée (images 1, 11, 21...).

  Approche:
  + numéroter les images
  + calculer le temps à chaque image (image $1$, $t = #qty[0.0][s]$)
  + calculer la vitesse moyenne de rotation
  + calculer la vitesse linéaire en bout de pale

  #figure(
    scaled-include(path("media/eolienne-sequence.typ"), width: 100%),
    caption: [
      Séquence d'images d'une éolienne à Cap-Chat (rotation dans le sens direct).
      Le point rouge marque le bout d'une pale.
    ],
  )<fig:wind-turbine-sequence>
]

Le pédalage est une autre application intéressante, dans le milieu sportif, de la relation entre vitesse angulaire et vitesse linéaire.
Le *développement* d'une bicyclette est la distance parcourue par celle-ci lors d'un tour de pédalier.
Le *braquet* est la combinaison entre le nombre de dents sur le plateau et le nombre de dents sur le pignon.
Compte tenu de la taille de la roue motrice (arrière), le braquet détermine le développement.

#{
  let pedalling = $frac(style: "horizontal", 90, 60)$

  interesting-note[
    À partir des dimensions du vélo (@fig:bike-transmission-data), il est possible de calculer sa vitesse de déplacement.

    #figure(
      scaled-include(path("media/velo-transmission.typ"), width: 80%),
      caption: [Données d'un problème de développement à vélo.],
    )<fig:bike-transmission-data>

    Vitesse de rotation du plateau ($omega_("plateau")$) en radians par seconde ($1$ tour correspond à $2 pi$ et $1$ minute à $60$ secondes)
    $
      omega_("plateau") = pedalling times 2 pi approx #qty[9.4][rad / s]
    $

    Vitesse linéaire de la chaine ($v_("chaine")$)
    $
      v_("chaine") & = r_("plateau") times omega_("plateau") \
      v_("chaine") & = 0.1 times pedalling times 2 pi approx #qty[0.94][m / s]
    $

    Vitesse de rotation du pignon ($omega_("pignon")$)
    $
      omega_("pignon") & = v_("chaine") / r_("pignon") \
      omega_("pignon") & = (0.1 times pedalling times 2 pi) / r_("pignon") approx #qty[31.4][rad/s]
    $

    Vitesse du vélo ($v_("vélo")$)
    $
      v_("vélo") & = R times omega_("pignon") \
      v_("vélo") & = R times ω_("plateau") times frac(style: "horizontal", r_("plateau"), r_("pignon")) \
      v_("vélo") & = 0.35 times (0.1 times pedalling times 2 pi) / 0.03 \
      v_("vélo") & approx #qty[11][m/s], "soit" #qty[39.6][km/h]
    $
  ]
}

Il faut remarquer dans le calcul que l'on n'utilise pas les valeurs numériques arrondies des résultats précédents, ce qui entrainerait une propagation des erreurs.
Il faut garder toutes les décimales du résultat pour le calcul suivant.
Sachez également que votre calculatrice garde en mémoire plus de chiffres qu'elle n'en affiche; faites donc les calculs à la suite.
La vitesse du vélo dépend donc du braquet ($frac(style: "horizontal", r_("plateau"), r_("pignon"))$), du rayon de la roue ($R$) et de la vitesse de pédalage ($omega_("plateau")$).
Ce petit calcul peut être intéressant lors de l'achat d'un vélo ou pour donner des consignes sur le plateau et le pignon que les élèves devraient utiliser pour certaines parties d'un parcours et ainsi avoir un bon rendement physiologique.

On parle souvent de #link("https://fr.wikipedia.org/wiki/Force_centrifuge")[force centrifuge] quand on évoque la rotation.
Cette force, que l'on ressent quand on fait tourner une fronde ou un seau plein d'eau, sous-entend qu'il y a une accélération.
Pour obtenir une trajectoire circulaire, il faut qu'il y ait une accélération vers le centre du cercle, c'est-à-dire une accélération #link("https://fr.wikipedia.org/wiki/Force_centrip%C3%A8te")[centripète].
La force centrifuge apparait en même temps que la force centripète, avec la même intensité, mais dirigée vers l'extérieur du cercle.
Ce n'est toutefois pas une force réelle : c'est une force fictive (force d'inertie), qui n'existe que du point de vue de l'objet qui tourne.

Utilisons la @fig:tangent-acceleration pour montrer la relation entre la vitesse de rotation et l'accélération centripète.
La vitesse est perpendiculaire au rayon.
Si on dessine le vecteur vitesse à deux instants $k-1$ et $k+1$ pour calculer l'accélération en $k$, on remarque que l'angle entre les deux vecteurs correspond à l'angle balayé lors de la rotation (car les vecteurs sont perpendiculaires au rayon).
Par construction géométrique, on montre que la variation de vitesse, et par conséquent l'accélération, est dirigée vers le centre; c'est une accélération centripète.
La norme de l'accélération se calcule par: $a_R = (Delta v)/(Delta t) = r omega^2$.


#figure(
  scaled-include(path("media/acceleration-centripete.typ"), width: 100%),
  caption: [Accélération centripète à vitesse angulaire constante.],
)<fig:tangent-acceleration>

Si la vitesse de rotation n'est pas constante, une accélération tangentielle de norme $a_T = r alpha$ apparait également.
