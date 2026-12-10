#import "../../common/lib.typ": *
#import "../energie-travail-puissance/media/tableau-puissances.typ": power-table
#import "media/trampoliniste-carpe.typ": carpe-reponse, carpe-vierge

#show heading.where(level: 2): it => it.body
#set math.frac(style: "horizontal")
#let blank = box(width: 2.5cm, stroke: (bottom: 0.5pt))

= Exercices

== Questions sur le cours
#set-question-section("exercices")
#let show-answers = false

#multiple-choice(
  [La cinématique est l'étude du mouvement des corps en],
  (
    MultipleChoiceAnswer(
      [faisant abstraction des causes du mouvement],
      is-right: true,
    ),
    MultipleChoiceAnswer([considérant les causes du mouvement]),
  ),
  answer-in-bold: show-answers,
)


#multiple-choice(
  [Newton a établi _trois principes_ du mouvement, qui sont],
  (
    MultipleChoiceAnswer([principe d'action-réaction], is-right: true),
    MultipleChoiceAnswer([principe de conservation de l'énergie]),
    MultipleChoiceAnswer(
      [principe fondamental de la dynamique],
      is-right: true,
    ),
    MultipleChoiceAnswer([principe d'inertie], is-right: true),
    MultipleChoiceAnswer([théorème #moment-cinetique.du]),
  ),
  answer-in-bold: show-answers,
)

#true-or-false(
  [_Principe d'inertie_: si un corps change de vitesse au cours du temps selon une direction, c'est que la somme des forces extérieures appliquées au système est non nulle dans cette direction],
  true,
  extra-content-to-answer: [Dans un référentiel galiléen.],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [La _gravité_ est (une seule réponse)],
  (
    MultipleChoiceAnswer([une force]),
    MultipleChoiceAnswer([égale au poids]),
    MultipleChoiceAnswer([une accélération], is-right: true),
  ),
  extra-content-to-answer: [Le poids est une force, la gravité une accélération et la masse une caractéristique inertielle telle que $arrow(W) = m arrow(g)$.],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [La surface, la vitesse et la force ont respectivement pour _unités_ (selon le Système international)],
  (
    MultipleChoiceAnswer([#unit[m^3], #unit[m / s], #unit[m / s^2]]),
    MultipleChoiceAnswer([#unit[m^2], #unit[m / s^2], #unit[N]]),
    MultipleChoiceAnswer([#unit[m^2], #unit[m / s], #unit[N]], is-right: true),
    MultipleChoiceAnswer([#unit[km^2], #unit[m/s], #unit[J]]),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [
    Un joueur de rugby court à #qty[6][m/s] et lance le ballon à une vitesse de #qty[-5][m/s] par rapport à lui.
    Quelle est la vitesse du ballon?
  ],
  (
    MultipleChoiceAnswer([#qty[1][km/h]]),
    MultipleChoiceAnswer([#qty[-1][m/s]]),
    MultipleChoiceAnswer([#qty[11][m/s]]),
    MultipleChoiceAnswer([#qty[1][m/s]], is-right: true),
  ),
  extra-content-to-answer: [Le ballon avance et il y aura une faute.#todo[Vérifier la faute : selon la loi 11.7 de World Rugby, c'est la direction du ballon à la sortie des mains qui compte (passe vers l'arrière par rapport au joueur).
      Le ballon peut donc avancer par rapport au sol sans qu'il y ait faute.]],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [La roue en gymnastique est un mouvement dans le _plan_],
  (
    MultipleChoiceAnswer([latéral]),
    MultipleChoiceAnswer([frontal], is-right: true),
    MultipleChoiceAnswer([horizontal]),
  ),
  side-content: scaled-include(path("media/roue-gymnastique.typ"), width: 100%),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [
    Le _poids_ de la joueuse de baseball peut être représenté par le _vecteur_],
  side-content: grid(
    columns: 2,
    column-gutter: 6pt,
    align: bottom,
    scaled-include(path("media/joueuse-baseball-vecteurs.typ"), width: 40%),
  ),
  (
    MultipleChoiceAnswer([rouge], is-right: true),
    MultipleChoiceAnswer([vert]),
    MultipleChoiceAnswer([jaune]),
  ),
  extra-content-to-answer: [Le poids est une force verticale dirigée vers le bas.],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [
    Quelle est la _norme_ du vecteur résultant (jaune), sachant que la vitesse horizontale est de #qty[4][m/s] et la vitesse verticale, de #qty[3][m/s]?
  ],
  (
    MultipleChoiceAnswer(qty[7][m/s]),
    MultipleChoiceAnswer(qty[5][m/s], is-right: true),
    MultipleChoiceAnswer(qty[12][m/s]),
  ),
  side-content: scaled-include(
    path("media/vitesse-resultante.typ"),
    width: 70%,
  ),
  extra-content-to-answer: [Il faut utiliser le théorème de Pythagore: $c = sqrt(a^2 + b^2) = sqrt(3^2 + 4^2) = 5$],
  answer-in-bold: show-answers,
)


#multiple-choice(
  [
    Un vélo se déplace de $A$ à $B$.
    Quelle est sa _vitesse_?
    #align(center, scaled-include(path("media/velo-a-b.typ"), width: 70%))
  ],
  (
    MultipleChoiceAnswer([$100 / 10 = #qty[10][m/s]$]),
    MultipleChoiceAnswer(
      [$(100 - 40) / (10-7) = #qty[20][m/s]$],
      is-right: true,
    ),
    MultipleChoiceAnswer([$(100 - 40) / 10 = #qty[6][m/s]$]),
  ),
  extra-content-to-answer: [$overline(V) = ("Position finale" - "Position initiale") / ("Instant final" - "Instant initial")$],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [
    Un athlète lance un poids à une vitesse d'éjection de #qty[12][m/s] et sous un angle de #to-degree(45).
    La vitesse horizontale du centre de masse du poids est
  ],
  (
    MultipleChoiceAnswer([constante tout au long du vol], is-right: true),
    MultipleChoiceAnswer([croissante au cours du vol]),
    MultipleChoiceAnswer([égale à $cos(45) times 12$], is-right: true),
    MultipleChoiceAnswer([nulle]),
    MultipleChoiceAnswer([égale à $sin(45) times 12$]),
  ),
  extra-content-to-answer: [
    - (a) puisque l’accélération horizontale est nulle, la vitesse est constante;
    - (c) puisque la vitesse horizontale correspond au côté adjacent et la vitesse d'éjection, à l’hypoténuse.
  ],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [
    \[_Sélectionner tous les énoncés justes_\] En chute libre (frottements aérodynamiques négligés)
  ],
  (
    MultipleChoiceAnswer(
      [deux objets de masses différentes suivent la même trajectoire s'ils ont les mêmes conditions initiales],
      is-right: true,
    ),
    MultipleChoiceAnswer(
      [le mouvement horizontal est rectiligne uniforme (vitesse constante)],
      is-right: true,
    ),
    MultipleChoiceAnswer([le mouvement vertical est rectiligne uniforme]),
    MultipleChoiceAnswer(
      [l'accélération verticale est celle de la gravité],
      is-right: true,
    ),
    MultipleChoiceAnswer([la trajectoire est parabolique], is-right: true),
  ),
  extra-content-to-answer: [
    - (a) la masse n'influence pas la trajectoire; seule la gravité, avec les conditions initiales, permet de déterminer le mouvement;
    - (b) la vitesse horizontale est constante, puisqu'aucune force n'est appliquée selon l'axe horizontal;
    - (d) la somme des forces est le poids ($sum_k arrow(F)_k = arrow(W)$), puisque $sum arrow(F)= m arrow(a)$ et que $arrow(W)= m arrow(g)$, alors $arrow(a)=arrow(g)$;
    - (e) la vitesse horizontale est constante et la verticale diminue proportionnellement au temps, ce qui donne une parabole.
  ],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [
    \[_Sélectionner tous les énoncés justes_\] Si la vitesse est constante et positive
  ],
  (
    MultipleChoiceAnswer(
      [la somme des forces extérieures exercées sur l'objet est positive],
    ),
    MultipleChoiceAnswer([l'accélération est nulle], is-right: true),
    MultipleChoiceAnswer([le mouvement est uniformément accéléré]),
    MultipleChoiceAnswer(
      [l'objet avance uniformément avec le temps ($x(t) = v t + x_i$)],
      is-right: true,
    ),
    MultipleChoiceAnswer([l'accélération est positive]),
  ),
  answer-in-bold: show-answers,
)


#multiple-choice(
  [
    Un gymnaste réalise #qty[1][tour] autour de la barre fixe en #qty[2][secondes]; sa vitesse angulaire est
  ],
  (
    MultipleChoiceAnswer([$2/1 = 2 #unit[rev / s]$]),
    MultipleChoiceAnswer([$1/2 = 0.5 #unit[rev / s]$], is-right: true),
    MultipleChoiceAnswer([$2π/2 = π #unit[rad / s]$], is-right: true),
    MultipleChoiceAnswer([$360 times 2 = 720 #unit[#sym.degree /s]$]),
    MultipleChoiceAnswer([nulle]),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [
    L'avion vole à une vitesse constante et laisse tomber un objet.
    L'objet touche le sol alors que l'avion se trouve en $t_f$.
    À quel endroit tombe-t-il?
    #align(center, scaled-include(
      path("media/avion-chute-objet.typ"),
      width: 70%,
    ))
  ],
  (
    MultipleChoiceAnswer([A]),
    MultipleChoiceAnswer([B]),
    MultipleChoiceAnswer([C]),
    MultipleChoiceAnswer([D]),
    MultipleChoiceAnswer([E], is-right: true),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [#moment-cinetique.Le du corps dépend],
  (
    MultipleChoiceAnswer(
      [#moment-cinetique.du de chacun des segments],
      is-right: true,
    ),
    MultipleChoiceAnswer([de l'accélération des segments]),
    MultipleChoiceAnswer(
      [#moment-cinetique.du des segments et de leur éloignement du centre de rotation],
      is-right: true,
    ),
    MultipleChoiceAnswer([de l'accélération angulaire des segments]),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [#moment-cinetique.Le en phase aérienne est],
  (
    MultipleChoiceAnswer([accéléré#moment-cinetique.e]),
    MultipleChoiceAnswer(
      [constant#moment-cinetique.e car le moment du poids calculé au centre de masse est nul],
      is-right: true,
    ),
    MultipleChoiceAnswer(
      [égal#moment-cinetique.e au produit du moment d'inertie par la vitesse angulaire],
      is-right: true,
    ),
    MultipleChoiceAnswer([toujours nul#if moment-cinetique.feminine { [le] }]),
    MultipleChoiceAnswer(
      [égal#moment-cinetique.e #moment-cinetique.au au décollage],
      is-right: true,
    ),
  ),
  extra-content-to-answer: [
    - (b) la seule force appliquée au système est le poids, dont le moment de force au centre de masse vaut $0$, donc il n’y a pas de variation de #moment-cinetique.name;
    - (c) définition #moment-cinetique.du d’un solide;
    - (e) puisqu'#if moment-cinetique.feminine [elle] else [il] est constant#moment-cinetique.e, sa valeur est celle au décollage.
  ],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [En phase aérienne,],
  (
    MultipleChoiceAnswer(
      [je peux modifier mon orientation sans avoir de #moment-cinetique.name],
      is-right: true,
    ),
    MultipleChoiceAnswer(
      [je peux diminuer mon moment d'inertie pour diminuer ma vitesse de rotation],
    ),
    MultipleChoiceAnswer(
      [je peux augmenter #if moment-cinetique.feminine { [ma] } else { [mon] } #moment-cinetique.name],
    ),
    MultipleChoiceAnswer(
      [je peux changer la direction du vecteur #moment-cinetique.name],
    ),
    MultipleChoiceAnswer(
      [je peux augmenter mon moment d'inertie pour diminuer ma vitesse de rotation],
      is-right: true,
    ),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [Quels éléments sont vrais à propos de l'image?],
  (
    MultipleChoiceAnswer(
      [le moment de la résistance calculé en $A$ tend à faire fléchir le coude],
    ),
    MultipleChoiceAnswer(
      [le moment de la force du biceps calculé en $A$ tend à faire fléchir le coude],
      is-right: true,
    ),
    MultipleChoiceAnswer(
      [l'intensité de la force musculaire pour obtenir l'équilibre est égale à $F_m = 0.3 times 50 / 0.02 = #qty[750][N]$],
      is-right: true,
    ),
    MultipleChoiceAnswer(
      [l'intensité de la force musculaire pour obtenir l'équilibre est égale à $F_m = 0.3 times 50 times 0.02 = #qty[0.3][N]$],
    ),
    MultipleChoiceAnswer(
      [le système de levier formé par $A$, $R$ et $F_m$ est de type interappui],
    ),
  ),
  side-content: scaled-include(path("media/levier-biceps.typ"), width: 75%),
  side-width: 30%,
  extra-content-to-answer: [- (e) Il s'agit d'un levier intermoteur.],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [Quels éléments sont vrais à propos de l'image?],
  (
    MultipleChoiceAnswer(
      [la quantité de mouvement du corps est la somme des quantités de mouvement de chacun des segments],
      is-right: true,
    ),
    MultipleChoiceAnswer(
      [la quantité de mouvement du corps dépend uniquement de la vitesse du centre de masse des segments],
    ),
  ),
  side-content: scaled-include(
    path("media/quantite-mouvement-segments.typ"),
    width: 70%,
  ),
  side-width: 30%,
  answer-in-bold: show-answers,
)

#multiple-choice(
  [Quels éléments sont vrais concernant les moments calculés en $A$?],
  (
    MultipleChoiceAnswer([le moment de F1 est supérieur au moment de F2]),
    MultipleChoiceAnswer([le moment de F3 est nul], is-right: true),
    MultipleChoiceAnswer(
      [la force F1 a l'aptitude à faire tourner le système dans le sens direct (inverse des aiguilles d'une montre)],
    ),
    MultipleChoiceAnswer(
      [la force F2 a l'aptitude à faire tourner le système dans le sens direct (inverse des aiguilles d'une montre)],
      is-right: true,
    ),
    MultipleChoiceAnswer(
      [la somme des moments des forces F1, F2 et F3 (moment résultant) a l'aptitude à faire tourner le système dans le sens direct (inverse des aiguilles d'une montre)],
      is-right: true,
    ),
  ),
  side-content: scaled-include(path("media/moments-forces-a.typ"), width: 100%),
  side-width: 30%,
  answer-in-bold: show-answers,
)

#multiple-choice(
  [Comment augmenter la profondeur de champ?],
  (
    MultipleChoiceAnswer([fermer le diaphragme], is-right: true),
    MultipleChoiceAnswer([ouvrir le diaphragme]),
    MultipleChoiceAnswer([s'éloigner de l'objet d'étude], is-right: true),
    MultipleChoiceAnswer([se rapprocher de l'objet d'étude]),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [Augmenter la vitesse d'obturation],
  (
    MultipleChoiceAnswer([diminue la luminosité], is-right: true),
    MultipleChoiceAnswer([augmente la luminosité]),
    MultipleChoiceAnswer([évite d'avoir des images floues], is-right: true),
    MultipleChoiceAnswer([permet de désentrelacer les images]),
  ),
  answer-in-bold: show-answers,
)

#written-question(
  [
    Si la distance entre deux cibles est de 1 mètre, que la distance entre le plan d'étude et la caméra est de 8 m, que la distance entre les cibles et la caméra est de 7 m et que la distance entre les cibles est de 800 pixels sur l'image, combien de mètres représente un déplacement de 1400 pixels de l'athlète?
  ],
  [
    En utilisant le théorème de Thalès:
    - #qty[1][m] dans le plan des cibles représente: #qty[1.142857][m] ($8 times 1 / 7$);
    - ainsi, un déplacement de #qty[1400][px], sachant que les cibles sont à #qty[800][px] l'une de l'autre, $L = 1.142857 times 1400 / 800 = #qty[2][m]$.
  ],
  show-answer: show-answers,
)

#written-question(
  [
    Quelle est l'énergie cinétique d'un plongeur corps carpé qui se déplace avec les caractéristiques suivantes:
    - vitesse angulaire: #qty[1.5][saltos / s];
    - vitesse linéaire: #qty[4][m/s];
    - masse: #qty[65][kg], moment d'inertie #qty[6][kg m^2].
  ],
  [
    $
      E_"CR" & = 1 / 2 times 6  & times & (1.5 times 2pi)^2 & = & #qty[266.5][J] \
      E_"CT" & = 1 / 2 times 65 & times & (4)^2             & = & #qty[520][J]
    $
    L’énergie cinétique du plongeur est de $266.5 + 520 = #qty[786.5][J]$.
  ],
  show-answer: show-answers,
)

#written-question(
  [
    Quelle est l'énergie cinétique d'un cycliste roulant à #qty[40][km/h]?
    On suppose les caractéristiques suivantes:
    - masse du vélo #qty[10][kg];
    - masse du cycliste #qty[70][kg].
  ],
  [
    $
      #[#qty[40][km/h] représente #qty[11.11][m/s] ($40 times 1000 / 3600$)] \
      E_"C" = 1 / 2 times (10+70) times 11.11^2 \
      E_"C" approx #qty[4938][J]
    $
  ],
  show-answer: show-answers,
)

#written-question(
  [À quelle vitesse doit rouler une voiture pour obtenir la même énergie si la masse de la voiture est de #qty[1000][kg]?
  ],
  [
    $
      E_"C" = 1/2 times m times v^2 = 1 / 2 times 1000 times v^2 = #qty[4938][J]\
      v^2 = 4938 / 500\
      v = #qty[3.14][m/s], #[soit environ #qty[11][km/h] ($3.14 times 3600 / 1000$)].
    $

  ],
  show-answer: show-answers,
)

#written-question(
  [Un travail concentrique est-il un travail positif ou négatif?],
  [positif],
  show-answer: show-answers,
)


#written-question(
  [Pourquoi une contraction isométrique ne produit-elle pas de travail?],
  [
    Parce qu’il n’y a pas de déplacement.
    Seule une force dont le point d’application se déplace travaille.
  ],
  show-answer: show-answers,
)

#multiple-choice(
  [
    Quel est le travail d'une force de #qty[35][N] sur #qty[2][m] selon un angle de #to-degree(60) avec la direction du déplacement?],
  (
    MultipleChoiceAnswer([$35 times 2 = #qty[70][J]$]),
    MultipleChoiceAnswer([$35 times 2 times 60 = #qty[4200][J]$]),
    MultipleChoiceAnswer([$35 times 2 times sin(60) = #qty[60.6][J]$]),
    MultipleChoiceAnswer(
      [$35 times 2 times cos(60) = #qty[35][J]$],
      is-right: true,
    ),
    MultipleChoiceAnswer([$35 times 2 times abs(sin(60)) = #qty[60.6][J]$]),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [Une force d'impact peut être réduite par],
  (
    MultipleChoiceAnswer([une plus grande déformation], is-right: true),
    MultipleChoiceAnswer([une plus petite déformation]),
    MultipleChoiceAnswer([un plus grand déplacement], is-right: true),
    MultipleChoiceAnswer([un plus petit déplacement]),
  ),
  extra-content-to-answer: [Une force doit travailler pour transformer l'énergie.],
  answer-in-bold: show-answers,
)

// Puissances de l'exercice : différentes de celles du chapitre (même allure),
// pour que la réponse ne puisse pas être recopiée
// (W_2a ≈ 38.8 J, W_2b ≈ 57.4 J ; chapitre : 48.9 J et 54.1 J)
#let exercise-powers = (
  p-shoulder: (
    0,
    12,
    20,
    26,
    30,
    28,
    22,
    14,
    6,
    10,
    20,
    28,
    10,
    -18,
    -36,
    -40,
    -30,
    -18,
    -6,
    0,
  ),
  p-elbow: (
    0,
    10,
    18,
    22,
    25,
    18,
    10,
    2,
    -6,
    -12,
    -15,
    -10,
    -2,
    6,
    12,
    14,
    10,
    6,
    2,
    0,
  ),
)

#written-question(
  [
    Calculer le travail des forces internes selon les deux formulations, à partir des puissances articulaires et de la formule des trapèzes.
    #power-table(answers: "hidden", ..exercise-powers)
  ],
  [
    #block(breakable: false, power-table(answers: "shown", ..exercise-powers))
  ],
  show-answer: show-answers,
)

#multiple-choice(
  [Quelles forces s'appliquent sur un système kayakiste --- bateau en mouvement?],
  (
    MultipleChoiceAnswer([résistance de vague], is-right: true),
    MultipleChoiceAnswer([résistance visqueuse], is-right: true),
    MultipleChoiceAnswer([poids], is-right: true),
    MultipleChoiceAnswer([résistance de trainée aérodynamique], is-right: true),
    MultipleChoiceAnswer(
      [force propulsive (résistance de trainée de la pale)],
      is-right: true,
    ),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [Même question à l'arrêt sans vent?],
  (
    MultipleChoiceAnswer([résistance de vague]),
    MultipleChoiceAnswer([résistance visqueuse]),
    MultipleChoiceAnswer([poids], is-right: true),
    MultipleChoiceAnswer([résistance de trainée aérodynamique]),
    MultipleChoiceAnswer(
      [force propulsive (résistance de trainée de la pale)],
    ),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [Même question à l'arrêt avec du vent?],
  (
    MultipleChoiceAnswer([résistance de vague]),
    MultipleChoiceAnswer([résistance visqueuse]),
    MultipleChoiceAnswer([poids], is-right: true),
    MultipleChoiceAnswer([résistance de trainée aérodynamique], is-right: true),
    MultipleChoiceAnswer(
      [force propulsive (résistance de trainée de la pale)],
      is-right: true,
    ),
  ),
  extra-content-to-answer: [Si le kayak ne bouge pas et qu’il y a du vent, une force doit compenser la résistance aérodynamique.],
  answer-in-bold: show-answers,
)

#written-question(
  [Le kayakiste reste-t-il vraiment immobile?],
  [Non, s’il n’y a pas de force qui compense la résistance aérodynamique.],
  show-answer: show-answers,
)

#multiple-choice(
  [Quels sont les avantages des pales creuses en kayak?],
  (
    MultipleChoiceAnswer([augmenter la force propulsive], is-right: true),
    MultipleChoiceAnswer(
      [augmenter le temps d'impulsion de la pale dans l'eau],
      is-right: true,
    ),
    MultipleChoiceAnswer([réduire la résistance aérodynamique]),
    MultipleChoiceAnswer([alléger le bateau par l'effet Bernoulli]),
    MultipleChoiceAnswer(
      [créer une force de portance de la pale dans l'eau],
      is-right: true,
    ),
    MultipleChoiceAnswer(
      [utiliser les muscles rotateurs du tronc],
      is-right: true,
    ),
  ),
  answer-in-bold: show-answers,
)

#written-question(
  [
    L'athlète suivante peut-elle produire une accélération horizontale de #qty[5.2][m/s^2], sachant qu'elle a les caractéristiques suivantes:
    - masse = #qty[50][kg];
    - coefficient de frottement statique: $0.5$;
    - lors de sa course, le sol exerce sur elle une réaction verticale de #qty[1000][N].
  ],
  [
    - déterminer la force de frottement limite $F_"lim" = mu N = 0.5 times 1000 = #qty[500][N]$;
    - selon $arrow(F) = m times arrow(a)$, ceci correspond à une accélération limite de $a = F_"lim" / m = 500 / 50 = #qty[10][m / s^2]$;
    - donc, oui, l’athlète peut produire une accélération de #qty[5.2][m/s^2] (car $5.2 < 10$) et ne glissera pas.

  ],
  side-content: scaled-include(path("media/coureuse-poussee.typ"), width: 70%),
  show-answer: show-answers,
)

#written-question(
  [Quelle est la vitesse relative de l'air si je cours à #qty[13][km/h] avec un vent de face de #qty[7][m/s]?
  ],
  [
    Il faut d'abord exprimer les variables dans les mêmes unités: $v_"course" = 13 times 1000 / 3600 = #qty[3.6][m/s]$;
    $
      v_"air" & = v_"course" + v_"vent" "(+ car le vent de face s'additionne)" \
      v_"air" & = 3.6 + 7 = #qty[10.6][m/s]
    $
  ],
  show-answer: show-answers,
)

#written-question(
  [
    Quelle est la résistance aérodynamique d'un cycliste les coudes posés en avant du guidon, sachant qu'il a les caractéristiques suivantes:
    - masse = #qty[70][kg];
    - masse volumique de l'air = #qty[1.22][kg/m^3];
    - vitesse = #qty[12][m/s];
    - aucun vent.
  ],
  [
    $
      R &= 1/2 times rho times C_x S times v^2 \
      R &= 1/2 times 1.22 times 0.3 times 12^2 #[($C_x S = 0.3$ est tiré des notes de cours)]\
      R &= #qty[26.4][N]
    $
  ],
  show-answer: show-answers,
)

#written-question(
  [
    Quel volume du _pull-boy_ doit être immergé pour produire une poussée d'Archimède de #qty[15][N], sachant que sa masse volumique est de #qty[51][kg/m^3]?
  ],
  [
    $
      norm(arrow(P)_A) = 15 = rho_"eau" times V_I times g\
      V_I = 15 / (1000 times 9.81) = #qty[0.0015][m^3]
    $
  ],
  show-answer: show-answers,
)

#multiple-choice(
  [\[_Trouver la ou les erreurs_\] Enjeux de la normalisation],
  (
    MultipleChoiceAnswer([enjeu économique: augmentation du temps de loisir]),
    MultipleChoiceAnswer(
      [enjeu sportif: situation d'égalité entre les concurrents],
    ),
    MultipleChoiceAnswer(
      [enjeu médical: $75%$ des accidents à l'école se produisent en éducation physique],
      is-right: true,
    ),
    MultipleChoiceAnswer([enjeu juridique: contentieux en cas d'accident]),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [Réglementation du sport au Québec],
  (
    MultipleChoiceAnswer(
      [la hauteur des haies doit correspondre à l'âge des participants],
    ),
    MultipleChoiceAnswer(
      [le contrepoids d'une haie doit être éloigné lorsque l'on monte la haie],
      is-right: true,
    ),
    MultipleChoiceAnswer(
      [dans les épreuves de sprint, une aire de décélération de 20 mètres est obligatoire],
    ),
    MultipleChoiceAnswer(
      [au soccer, les buts doivent obligatoirement être ancrés au sol],
    ),
    MultipleChoiceAnswer(
      [au football, le participant doit porter un casque homologué],
      is-right: true,
    ),
  ),
  extra-content-to-answer: [
    - (a) doit correspondre à l'âge, mais également au niveau et à la vitesse de course;
    - (c) ou prévoir un tapis de réception;
    - (d) ou être accrochés au mur ou maintenus par un contrepoids.

  ],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [Quel casque peut subir plusieurs chocs?],
  (
    MultipleChoiceAnswer([vélo]),
    MultipleChoiceAnswer([moto]),
    MultipleChoiceAnswer([ski]),
    MultipleChoiceAnswer([planche à neige]),
    MultipleChoiceAnswer([hockey], is-right: true),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [\[_Trouver la ou les erreurs_\] Les caractéristiques d'un casque de vélo sont],
  (
    MultipleChoiceAnswer([glisser sur la chaussée]),
    MultipleChoiceAnswer([protéger contre les objets pointus], is-right: true),
    MultipleChoiceAnswer([ventiler]),
    MultipleChoiceAnswer([rester en place]),
    MultipleChoiceAnswer([distribuer les forces]),
    MultipleChoiceAnswer([amortir un unique choc]),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [\[_Trouver la ou les erreurs_\] Les qualités sportives d'un sol sont],
  (
    MultipleChoiceAnswer([résistance à l'abrasion], is-right: true),
    MultipleChoiceAnswer([souplesse]),
    MultipleChoiceAnswer([amortissement]),
    MultipleChoiceAnswer([glissance]),
    MultipleChoiceAnswer([élasticité]),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [\[_Trouver la ou les erreurs_\] Le diagramme force-enfoncement donne des renseignements sur],
  (
    MultipleChoiceAnswer([enfoncement maximal]),
    MultipleChoiceAnswer([force maximale]),
    MultipleChoiceAnswer([enfoncement résiduel]),
    MultipleChoiceAnswer([vitesse maximale], is-right: true),
    MultipleChoiceAnswer([comportement viscoélastique du sol]),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [La surface comprise entre les branches de charge et de décharge correspond à],
  (
    MultipleChoiceAnswer([l'énergie restituée]),
    MultipleChoiceAnswer([la déformation résiduelle]),
    MultipleChoiceAnswer([l'énergie absorbée], is-right: true),
    MultipleChoiceAnswer([la perméabilité du sol]),
  ),
  answer-in-bold: show-answers,
)

#written-question(
  [
    \[_Compléter le texte_\] Pour #blank un marqueur en trois dimensions, il faut que le marqueur soit vu par au moins #blank caméras qui sont #blank.
  ],
  [
    #set enum(numbering: "(a)")
    + reconstruire
    + deux
    + calibrées
  ],
  extra-content-to-answer: emph[Pour _reconstruire_ un marqueur en trois dimensions, il faut que le marqueur soit vu par au moins _deux_ caméras qui sont _calibrées_.],
  show-answer: show-answers,
)

#written-question(
  [
    \[_Compléter le texte_\] Le cycle de marche comprend deux phases : la phase de #blank (de $0$ à $60%$ du cycle) et la phase d'oscillation.
    La première se divise en trois périodes : la réception, l'#blank et la #blank.
    La seconde se divise en deux périodes : l'#blank et l'atteinte.
  ],
  [
    #set enum(numbering: "(a)")
    + support
    + appui intermédiaire
    + poussée
    + envol
  ],
  extra-content-to-answer: emph[Le cycle de marche comprend deux phases : la phase de _support_ (de $0$ à $60%$ du cycle) et la phase d'oscillation.
    La première se divise en trois périodes : la réception, l'_appui intermédiaire_ et la _poussée_.
    La seconde se divise en deux périodes : l'_envol_ et l'atteinte.],
  show-answer: show-answers,
)

#written-question(
  [
    \[_Compléter le texte_\] Avec la maturité (de l'enfant à 7 ans), la cadence de marche #blank, la longueur des pas augmente, la vitesse #blank, et l'écart entre les pieds par rapport à la largeur du bassin #blank.
  ],
  [
    #set enum(numbering: "(a)")
    + diminue
    + augmente
    + diminue
  ],
  extra-content-to-answer: emph[Avec la maturité (de l'enfant à 7 ans), la cadence de marche _diminue_, la longueur des pas augmente, la vitesse _augmente_, et l'écart entre les pieds par rapport à la largeur du bassin _diminue_.],
  show-answer: show-answers,
)

#written-question(
  [
    \[_Compléter le texte_\] La force #blank lors de la marche montre une succession de décélération puis #blank qui correspondent à la #blank et à la poussée.
  ],
  [
    #set enum(numbering: "(a)")
    + horizontale
    + d'accélération
    + réception
  ],
  extra-content-to-answer: emph[La force _horizontale_ lors de la marche montre une succession de décélération puis _d'accélération_ qui correspondent à la _réception_ et à la poussée.],
  show-answer: show-answers,
)

#written-question(
  [
    \[_Compléter le texte_\] Le genou et la cheville ont respectivement des actions musculaires principalement en #blank et #blank.#todo[Question à revoir ou à retirer : les notes ne traitent pas des actions musculaires.
      Au genou, ce sont surtout les extenseurs (quadriceps) qui travaillent lors de la réception; "flexion" est discutable.]
  ],
  [
    #set enum(numbering: "(a)")
    + flexion
    + flexion plantaire
  ],
  extra-content-to-answer: emph[Le genou et la cheville ont respectivement des actions musculaires principalement en _flexion_ et _flexion plantaire_.],
  show-answer: show-answers,
)

#written-question(
  [
    \[_Compléter le texte_\] La course se caractérise par l'absence d'appui #blank et par des phases #blank représentant #blank$%$ de la durée du cycle.
  ],
  [
    #set enum(numbering: "(a)")
    + bipodal
    + aériennes
    + $20-30$
  ],
  extra-content-to-answer: emph[La course se caractérise par l'absence d'appui _bipodal_ et par des phases _aériennes_ représentant _$20-30%$_ de la durée du cycle.],
  show-answer: show-answers,
)

#written-question(
  [
    \[_Compléter le texte_\] Les pics de force verticale lors de la marche atteignent environ #blank$%$ du poids alors que le pic passif lors de la course peut représenter #blank fois le poids du sujet.
  ],
  [
    #set enum(numbering: "(a)")
    + $115$
    + deux
  ],
  extra-content-to-answer: emph[Les pics de force verticale lors de la marche atteignent environ $115%$ du poids alors que le pic passif lors de la course peut représenter _deux_ fois le poids du sujet.],
  show-answer: show-answers,
)

#multiple-choice(
  [Contrairement aux muscles fusiformes, les muscles penniformes],
  (
    MultipleChoiceAnswer(
      [produisent plus de déplacement lors de la contraction],
    ),
    MultipleChoiceAnswer([sont striés]),
    MultipleChoiceAnswer([produisent plus de force], is-right: true),
    MultipleChoiceAnswer(
      [se caractérisent par une organisation désordonnée des fibres musculaires],
    ),
    MultipleChoiceAnswer([sont plus gros]),
  ),
  extra-content-to-answer: [
    - (b) les deux sont striés;
    - (c) ils produisent plus de force, car il y a plus de fibres en parallèle;
    - (e) ils ne sont pas forcément plus gros.
  ],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [\[_Sélectionner tous les énoncés justes_\] Lors de la contraction complète de la myofibrille],
  (
    MultipleChoiceAnswer([la force est maximale]),
    MultipleChoiceAnswer([il n'y a pas de ponts actomyosine]),
    MultipleChoiceAnswer([la contraction est excentrique]),
  ),
  extra-content-to-answer: [
    - Aucune réponse n'est vraie;
    - (a) le muscle est trop raccourci pour générer sa force maximale;
    - (b) quelques ponts existent encore;
    - (c) la contraction n'est pas forcément excentrique.
  ],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [Pour produire un moment de force maximal au niveau d'une articulation, il faut],
  (
    MultipleChoiceAnswer(
      [que le muscle agoniste ait un bras de levier minimal],
    ),
    MultipleChoiceAnswer([que la contraction soit isométrique]),
    MultipleChoiceAnswer(
      [que la longueur du muscle soit optimale (nombreux ponts actomyosine)],
      is-right: true,
    ),
    MultipleChoiceAnswer(
      [que la contraction soit concentrique à faible vitesse],
    ),
    MultipleChoiceAnswer([que le muscle soit le plus raccourci possible]),
  ),
  extra-content-to-answer: [
    - (a) plus le bras de levier sera grand, plus le moment sera grand;
    - (b) une force musculaire plus grande est atteinte en excentrique;
    - (c) le muscle produira plus de force.
      Toutefois, un muscle très étiré peut également produire beaucoup de force;
    - (d) voir b;
    - (e) un muscle raccourci ne produit pas beaucoup de force.
  ],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [\[_Sélectionner tous les énoncés justes_\] Dans le modèle musculaire de Hill à trois composantes],
  (
    MultipleChoiceAnswer(
      [la composante contractile représente la production de force par les ponts actomyosine],
      is-right: true,
    ),
    MultipleChoiceAnswer(
      [le tendon fait partie de la composante élastique parallèle],
    ),
    MultipleChoiceAnswer(
      [la titine fait partie de la composante élastique série],
    ),
    MultipleChoiceAnswer(
      [les tissus conjonctifs qui entourent les fibres (épimysium, périmysium, endomysium) sont représentés par la composante élastique parallèle],
      is-right: true,
    ),
    MultipleChoiceAnswer(
      [la composante élastique série ne représente que le tendon],
    ),
  ),
  extra-content-to-answer: [
    - (b) le tendon est en série avec la composante contractile : il fait partie de la composante élastique série;
    - (c) la titine s'étire en même temps que les fibres : elle fait partie de la composante élastique parallèle;
    - (e) la composante élastique série comprend aussi l'élasticité propre des ponts actomyosine (partie active), en plus du tendon et de l'aponévrose (partie passive).
  ],
  answer-in-bold: show-answers,
)

#multiple-choice(
  [La force développée par un muscle activé et très allongé correspond principalement à],
  (
    MultipleChoiceAnswer([la nature isométrique de la contraction]),
    MultipleChoiceAnswer(
      [la sollicitation importante des structures élastiques passives],
      is-right: true,
    ),
    MultipleChoiceAnswer([le nombre de ponts actomyosine]),
    MultipleChoiceAnswer(
      [la sollicitation importante des structures élastiques actives],
    ),
    MultipleChoiceAnswer([la nature excentrique de la contraction musculaire]),
  ),
  answer-in-bold: show-answers,
)

#multiple-choice(
  [Les pieds orientés excessivement en pronation vont entrainer],
  (
    MultipleChoiceAnswer([genu valgum], is-right: true),
    MultipleChoiceAnswer([rotation latérale de la cuisse et de la jambe]),
    MultipleChoiceAnswer([réduction de la courbure lombaire]),
    MultipleChoiceAnswer(
      [usure des chaussures sur le bord médial],
      is-right: true,
    ),
    MultipleChoiceAnswer(
      [augmentation des pressions sur la partie latérale du genou],
      is-right: true,
    ),
  ),
  answer-in-bold: show-answers,
)

#written-question(
  [
    En utilisant la table de Winter (@table:winter) et la figure suivante, construire graphiquement la position du centre de masse.
    #align(center, carpe-vierge(width: 70%))
  ],
  [
    #carpe-reponse(width: 80%)
  ],
  show-answer: show-answers,
)

#pagebreak(weak: true)
== Réponses aux petites questions de cours
#answers("exercices", spacing: 18pt)
