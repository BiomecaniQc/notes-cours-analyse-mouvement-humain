#import "../../common/lib.typ": *


= Moments de force
#learning-objectives((
  "Savoir calculer un moment de force",
  "Connaitre l'intérêt des différents types de levier",
))

Le #link("https://fr.wikipedia.org/wiki/Moment_de_force_%28m%C3%A9canique%29")[*moment de force*] ($arrow(M)$) est l'aptitude d'une force à faire tourner un système mécanique autour d'un point donné qu'on nomme pivot.
Il se calcule comme le produit vectoriel du bras de levier (vecteur $arrow(O M)$) et de la force ($arrow(F)$): $arrow(M)_(arrow(F),O) = arrow(O M) and arrow(F)$.
Le calcul de tous les moments (#eg, moment de la quantité de mouvement, moment de force) fait intervenir un
#link("https://fr.wikipedia.org/wiki/Produit_vectoriel")[produit vectoriel].
Cette notion sera donc utile par la suite.
Le produit vectoriel de deux vecteurs donne un vecteur qui est perpendiculaire au plan formé par les deux vecteurs: $arrow(C) = arrow(A) and arrow(B)$ (@fig:cross-product-perpendicular).

#figure(
  scaled-include(path("media/produit-vectoriel.typ"), width: 45%),
  caption: [Le produit vectoriel de $arrow(A)$ et $arrow(B)$ donne un vecteur $arrow(C)$ perpendiculaire au plan formé par $arrow(A)$ et $arrow(B)$.],
)<fig:cross-product-perpendicular>


L'expression vectorielle peut être retrouvée grâce au moyen mnémotechnique présenté à la @fig:cross-product-mnemonic.
Il suffit d'écrire les vecteurs sous forme de deux colonnes, de barrer la première ligne, celle des $x$, et de répéter les composantes pour obtenir deux colonnes de 5 lignes.
Ensuite, chaque composante se calcule comme la différence de deux produits.

#figure(
  scaled-include(path("media/produit-vectoriel-methode.typ"), width: 70%),
  caption: [Moyen mnémotechnique pour retrouver l'expression d'un produit vectoriel.],
)<fig:cross-product-mnemonic>

Lorsque l'on travaille dans le plan $x O y$, par exemple, le vecteur moment (de force ou #moment-cinetique.name) est porté par l'axe $O z$, celui qui est perpendiculaire au plan $x O y$.
En développant l'expression du produit vectoriel entre $arrow(A)$ et $arrow(B)$ en posant les composantes en $z$ égales à zéro, on retrouve uniquement une composante en $z$ pour le vecteur $arrow(C)$.

$
  vec(x_C, y_C, z_C) =
  vec(x_A, y_A, 0) and vec(x_B, y_B, 0) =
  vec(y_A dot.op 0 - 0 dot.op y_B, 0 dot.op x_B - x_A dot.op 0, x_A dot.op y_B - y_A dot.op x_B) =
  vec(0, 0, x_A dot.op y_B - y_A dot.op x_B).
$

== Paramètres du moment de force
L'intensité d'un moment de force dépend de trois paramètres que nous allons illustrer par l'exemple d'une clé qui desserre un écrou (@fig:wrench-moment-parameters).
Pour augmenter l'effort créé par la main sur l'écrou par l'intermédiaire de la clé (un levier), on peut tout d'abord éloigner la main du centre de rotation.
Dans ce cas, on joue sur la longueur du bras de levier.
Une autre possibilité est d'augmenter l'intensité de la force que l'on applique sur la clé.
Enfin, l'orientation de la force est importante: il est préférable que la force soit appliquée perpendiculairement au bras de levier.
Dans ce cas précis, toute la force sert à faire tourner.
Si la force n'est pas perpendiculaire, seule une partie contribue au moment de force tandis que l'autre est une force de traction-compression inutile.

#figure(
  scaled-include(path("media/cle-moment.typ"), width: 80%),
  caption: [Comment augmenter l'intensité d'un moment de force?],
)<fig:wrench-moment-parameters>

La norme du produit vectoriel se calcule comme le produit des normes des vecteurs par la valeur absolue du sinus de l'angle formé par les deux vecteurs.
L'intensité peut se représenter comme l'aire du parallélogramme formé par les deux vecteurs (@fig:cross-product-area-angle); plus les vecteurs sont longs et forment un angle droit, plus l'aire est grande.
Le sinus d'un angle de #to-degree(90) vaut $1$ et cette valeur tend vers $0$ lorsque l'angle se rapproche de #to-degree(0) ou de #to-degree(180) (vecteurs colinéaires).

#figure(
  scaled-include(path("media/produit-vectoriel-aire.typ"), width: 100%),
  caption: [L'intensité d'un produit vectoriel dépend de la norme des vecteurs et de l'angle formé par les deux vecteurs.],
)<fig:cross-product-area-angle>


Il est possible de regrouper le bras de levier apparent avec le sinus de l'angle pour obtenir le bras de levier réel, c'est-à-dire la plus courte distance (distance perpendiculaire) entre le centre de rotation et la droite qui porte le vecteur force, ou encore de regrouper la force avec le sinus de l'angle pour obtenir la force effective, c'est-à-dire la composante de la force qui est perpendiculaire au bras de levier.
Des exemples de ces deux méthodes sont montrés à la @fig:lever-arm-effective-force.


#figure(
  scaled-include(path("media/bras-levier-force-effective.typ"), width: 90%),
  caption: [Représentation graphique de l'expression de l'intensité d'un moment : le $sin theta$ se regroupe soit avec le bras de levier, soit avec la force.],
)<fig:lever-arm-effective-force>

== Leviers
#see-handbook[Chapitre 3]

Le levier fait partie des six machines simples (#ie, levier, roue et axe, poulie, plan incliné, coin et vis).
Un levier est une pièce rigide, allongée, généralement en liaison pivot, qui permet de transformer un mouvement.
Le centre de rotation est appelé le point d'appui et le bras de levier est la distance séparant une extrémité de son point d'appui.
Le bras de levier du côté de la force motrice est dit bras de force et celui du côté de la résistance, bras de résistance (@fig:first-class-lever-components).

#figure(
  scaled-include(path("media/levier-composantes.typ"), width: 75%),
  caption: [Composantes d'un levier de type interappui.],
)<fig:first-class-lever-components>

Selon la disposition des éléments du levier, il est possible de déplacer de lourdes charges (#eg, une brouette) ou de créer de grands déplacements (#eg, la plupart des articulations du corps humain).
Il existe trois types de leviers: interappui, intermoteur et interrésistant (@fig:lever-types-advantages).

#figure(
  include "media/leviers-avantages.typ",
  caption: [Avantage mécanique ou cinématique des leviers.],
)<fig:lever-types-advantages>

Pour avoir un équilibre statique, il faut que la somme des forces extérieures et la somme des moments des forces extérieures soient nulles; ce sont des égalités vectorielles.

On retrouve ces deux conditions lorsque l'on analyse un système de leviers en équilibre.
Selon la définition du produit vectoriel, le moment d'une force est soit positif, soit négatif, en fonction du référentiel et du sens dans lequel la force ferait tourner le système.

#interesting-note[
  Par exemple, dans la @fig:moment-sign-convention, il suffit d'imaginer dans quel sens tournerait l'objet autour du point $O$ si une force $arrow(F)$ était appliquée.
  Le sens positif faisant tourner de $x$ vers $y$, les moments de force $F_5$ et $F_6$ sont positifs alors que ceux de $F_1$, $F_2$ et $F_4$ sont négatifs.
  Le moment de $F_3$ est nul, car sa droite d'action passe par $O$.

  #figure(
    scaled-include(path("media/signe-moments.typ"), width: 80%),
    caption: [Le signe des moments de forces extérieures dépend du sens dans lequel elles feraient tourner l'objet autour de $O$ (bleu : positif; orange : négatif).],
  )<fig:moment-sign-convention>
]

Dans un système de leviers, on trouve trois forces: la résistance ($arrow(R)$) (#eg, la charge que l'on veut déplacer), la force motrice ($arrow(F)$) (#eg, la force que l'on doit produire) et la réaction au niveau du point d'appui.
Pour qu'il y ait équilibre, il faut dans un premier temps que la somme de ces trois forces soit égale à $0$.
Dans l'exemple de la @fig:lever-static-equilibrium, la résistance et la force motrice sont des forces négatives (orientées vers le bas); la réaction au niveau du point d'appui sera donc positive.
Elle est opposée à la somme des deux autres.

#figure(
  scaled-include(path("media/levier-equilibre.typ"), width: 65%),
  caption: [Le moment de la résistance $arrow(R)$ par rapport à $O$ est positif et celui de la force $arrow(F)$ négatif; la réaction en $O$ compense $arrow(R) + arrow(F)$.],
)<fig:lever-static-equilibrium>

On remarque que la résistance provoque un moment de force positif calculé au point d'appui ($O$) alors que la force motrice entraine un moment négatif.
Comme la réaction (force positive représentée en or) est appliquée en $O$, son bras de levier est nul et par conséquent son moment vaut zéro.

#figure(
  scaled-include(path("media/levier-vitesses.typ"), width: 55%),
  caption: [Les vitesses des extrémités d'un levier sont proportionnelles aux bras de levier.],
)<fig:lever-end-velocities>


Si à présent on s'intéresse à la cinématique, le rapport des bras de levier présente également un avantage.
Dans ce cas, un faible déplacement appliqué au bras le plus court entraine un plus grand déplacement pour le bras le plus long.
Comme ces deux déplacements se produisent en même temps, la vitesse est proportionnelle au rapport des bras de levier (@fig:lever-end-velocities).
Par exemple, si l'extrémité d'un bras de #qty[1][m] se déplace à une vitesse de #qty[1][m / s], celle d'un bras de #qty[3][m] se déplacera à une vitesse de $frac(style: "horizontal", 3, 1) times #qty[1][m / s]$.
Un levier permet de transformer un déplacement, une vitesse ou une accélération selon le rapport de ses bras de levier.
À l'aide d'une classification en leviers interappui, interrésistant et intermoteur, nous allons illustrer la manière dont le corps humain, ainsi que plusieurs outils courants, sont conçus pour bénéficier des avantages mécaniques (force versus cinématique) des systèmes de leviers.

=== Levier interappui
Dans ce premier type de levier, le point d'appui est entre la force motrice et la résistance, comme dans l'exemple précédent.
C'est le cas présenté dans les figures ci-dessus.

#figure(
  scaled-include(path("media/leviers-inter-appui.typ"), width: 90%),
  caption: [Exemples de leviers interappui.],
)<fig:first-class-lever-examples>

Dans le cas de la paire de ciseaux (@fig:first-class-lever-examples), plus l'objet à couper est loin du pivot, plus il faudra de force pour le couper.
Pour bénéficier de l'avantage mécanique, on rapproche spontanément l'objet à couper du pivot.

=== Levier interrésistant
Un levier interrésistant se caractérise par une résistance placée entre la force motrice et le pivot.
Ces leviers sont plutôt présents dans des mécanismes créés par l'humain (#eg, la brouette), car ils présentent un avantage mécanique important.
L'intensité de la force que la personne doit développer est plus faible que celle de la résistance.
Dans le cas de la brouette, il est possible de soulever une charge bien plus importante que celle que l'on pourrait porter sur son dos ou à bout de bras.
Par contre, on rencontre peu de leviers de type interrésistant dans le corps humain.

#figure(
  scaled-include(path("media/brouette.typ"), width: 60%),
  caption: [Exemple de levier interrésistant : l'équilibre d'une brouette.],
)<fig:wheelbarrow-lever>

Le rapport $frac(style: "horizontal", b, a)$ (@fig:wheelbarrow-lever) montre l'avantage mécanique de ce type de levier.

=== Levier intermoteur
Dans ce type de levier, la force motrice est au milieu.
Ces leviers sont les plus nombreux dans l'appareil locomoteur.
Le bras de résistance n'est pas favorable à une grande efficacité, mais le point d'application de la force, proche de l'axe, engendre des mouvements plus amples.
Ils présentent un avantage cinématique.

D'une façon générale, les rapports entre bras de force et bras de résistance sont en faveur de la cinématique.
Comme le muscle se contracte sur une faible amplitude (quelques centimètres), il faut que le rapport des bras de levier permette un plus grand déplacement pour effectuer tous les gestes de la vie quotidienne.
En contrepartie de ce faible raccourcissement musculaire, les muscles sont capables de générer de très grandes forces pour pouvoir déplacer des objets lourds.
On comprend aisément comment des différences interindividuelles sur les insertions musculaires et les longueurs des segments peuvent conduire à des capacités physiques très différentes, et ce, pour une même masse musculaire.


#interesting-note[
  _Exercice:_ Calculer la force musculaire du brachial pour maintenir un cube de $#qty[0.1][m]$ de côté et de masse volumique $#qty[3058][kg / m^3]$ (@fig:brachialis-lever-arm).
  Le bras de levier résistant est de $#qty[30][cm]$ et les bras de levier des forces musculaires sont de $#qty[24][mm]$ (sujet de gauche) et de $#qty[44][mm]$ (sujet de droite).

  #figure(
    scaled-include(path("media/bras-levier-brachial.typ"), width: 80%),
    caption: [Effet du bras de levier sur la force musculaire : même charge, insertion du brachial à #qty[24][mm] (gauche) ou #qty[44][mm] (droite) du coude.],
  )<fig:brachialis-lever-arm>

  _Attention: il faut exprimer toutes les grandeurs en unités du Système international._

  Le moment de force du cube est le produit de son poids (produit de la masse par l'accélération gravitationnelle) par le bras de levier.
  La masse volumique ($rho$) est le rapport entre la masse ($m$) d'un objet et son volume ($V$), soit $rho = frac(style: "horizontal", m, V)$.
  On trouve donc la masse en isolant $m$ dans l'équation :
  $
    V = 0.1 times 0.1 times 0.1 = #qty[0.001][m^3] \
    m = rho V \
    m = 0.001 times 3058 = #qty[3.058][kg]
  $
  Ceci équivaut à un poids de $norm(arrow(W)_"cube") = 3.058 times 9.81 = #qty[30][N]$.
  Le moment du poids s'écrit donc:
  $
    M_"cube" = norm(arrow(W)_"cube") times d_"cube" = 30 times 0.3 = #qty[9][N m].
  $
  On sait que $M_"cube"$ est égal à $M_"muscle"$, qui est le produit de la force musculaire $F_"muscle"$ par le bras de levier ($d_"muscle"$), soit :
  $
    "Pour le sujet 1:" M_1 = F_"muscle" times 0.024 = 9\
    "Pour le sujet 2:" M_2 = F_"muscle" times 0.044 = 9
  $
  On en déduit la force musculaire:
  $
    "Pour le sujet 1:" F_"muscle" = 9 / 0.024 = #qty[375][N] \
    "Pour le sujet 2:" F_"muscle" = 9 / 0.044 = #qty[205][N].
  $
]
