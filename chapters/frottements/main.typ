#import "../../common/lib.typ": *

= Frottements sec et visqueux
#learning-objectives((
  "Connaitre les conditions de glissement",
  "Intérêt des forces aérodynamiques: portance et trainée",
  "Connaitre les conditions pour flotter et avancer dans l'eau",
))

Dans ce chapitre, nous abordons les frottements entre les solides, puis avec les fluides.
Les modèles présentés sont les plus simples et reposent sur des hypothèses simplificatrices.
Ce chapitre va nous aider à comprendre pourquoi on modifie notre démarche pour avancer sur la glace, quelles sont ces fameuses forces dont le travail intervient dans le calcul de la dépense énergétique à partir du théorème de l'énergie cinétique, et pourquoi on utilise différentes surfaces pour fabriquer des équipements sportifs.
Concernant l'aérodynamique, nous pourrons comprendre le principe de l'aile, qui permet à un avion de voler ou à une voiture de course d'avoir un meilleur contact avec le sol, pour finalement comprendre ces forces provenant des écoulements de l'air autour de nous, qui "nous ralentissent et nous portent", ainsi que les facteurs qui les affectent.
Enfin, en abordant l'hydrodynamique, nous ferons une petite parenthèse sur les conditions de la flottaison avant d'aborder les frottements de l'eau sur un corps, une pale ou un bateau, pour comprendre comment créer des forces propulsives et diminuer les résistances.

== Forces de frottement solide
Le frottement d'un objet posé sur le sol dépend du poids de l'objet et de la nature des surfaces en contact.
Un tapis de réception pour la gymnastique ou l'escalade a toujours le même poids, mais, placé à l'endroit, il offre une grande résistance au déplacement, ce qui évite qu'il glisse à chaque réception.
Au contraire, placé à l'envers (#ie, sur la surface destinée au contact avec l'élève), il peut glisser très facilement.
Cela évite également que l'élève se blesse parce que ses pieds "accrochent" le tapis, ou qu'il se brule au contact de cette surface.
On dit que la force de frottement est une force tangentielle (parallèle à la surface de contact) et de sens opposé au déplacement.
Son intensité maximale est donnée d'une façon très simplifiée par la #link("https://fr.wikipedia.org/wiki/Loi_de_Coulomb_%28m%C3%A9canique%29")[loi de Coulomb]: $norm(arrow(F)_t) = mu norm(arrow(F)_n)$; elle est égale au produit du coefficient de frottement ($mu$, également appelé coefficient d'adhérence ou de friction) par l'intensité de la force normale ($F_n$), c'est-à-dire la force perpendiculaire à la surface de contact.

Dans le cas de l'objet posé sur le sol, le coefficient de frottement dépend des matériaux qui composent le revêtement du sol et l'objet, et la force normale est la réaction du poids ($arrow(R)_arrow(W)$).
Ainsi, pour un objet de poids $arrow(W)$ déposé au sol avec lequel il existe une friction de coefficient $mu$, il y a une force de friction causée par le poids ($arrow(R)_t_arrow(W)$, voir @fig:coulomb-friction-weight) :
$
  norm(arrow(R)_t_arrow(W)) & = mu norm(arrow(R)_n_arrow(W)) \
  norm(arrow(R)_t_arrow(W)) & = mu norm(-arrow(W)) = mu norm(arrow(W)).
$
#figure(
  caption: [La force de frottement $arrow(R)_t_arrow(W)$ selon la loi de Coulomb dépend de la force normale du poids $arrow(R)_n_arrow(W)$.],
  scaled-include(path("media/frottement-coulomb.typ"), width: 55%),
)<fig:coulomb-friction-weight>
de sorte que, si une force de traction $arrow(F)$ est appliquée à cet objet, celui-ci ne se mettra en mouvement que si la force de traction est supérieure à la force de friction, soit $norm(arrow(F)) > mu_s norm(arrow(W))$.
C'est une valeur limite, et on parle dans ce cas de frottement statique ($mu_s$).

Lorsque la force de traction (axe des $x$ de la @fig:friction-coefficients) augmente, la force de frottement augmente sans que l'objet bouge.
Pour conserver l'équilibre, cette force de frottement est l'opposée de la force de traction (même direction, sens opposé et même intensité ou norme).
Lorsque la force de traction dépasse l'intensité seuil (la valeur limite), $norm(arrow(F)) > mu_s norm(arrow(F)_n)$, la boite commence à bouger.
D'après le principe fondamental de la dynamique, l'accélération de l'objet dépendra de la différence entre la force de traction et la force de frottement ainsi que de la masse de l'objet trainé.

Une fois la boite mise en mouvement, quelle que soit la vitesse de déplacement, la force de frottement devient constante et dépend du coefficient de frottement #coefficient-cinetique.name ($mu_(#coefficient-cinetique.symbol)$).
La force maximale de frottement lors de la phase de frottement statique est souvent plus importante que la force de frottement #coefficient-cinetique.name.
On utilise alors un coefficient de friction statique ($mu_s$) et un coefficient de friction #coefficient-cinetique.name ($mu_#coefficient-cinetique.symbol$) tels que $mu_s > mu_#coefficient-cinetique.symbol$.
La force de friction est donc définie par deux équations qui dépendent de la présence ou de l'absence de vitesse de l'objet tracté:
$
  norm(arrow(R)_t) = cases(
    norm(arrow(F)) & "si" arrow(v) = arrow(0) "et" norm(arrow(F)) <= mu_s norm(arrow(W)),
    mu_(#coefficient-cinetique.symbol) norm(arrow(W)) & "sinon (l'objet glisse)"
  )
$
et $arrow(R)_t$ est toujours de sens opposé au déplacement (ou à la force de traction lorsque l'objet est immobile).

#figure(
  caption: [La force de frottement augmente en fonction de la force de traction puis se stabilise alors que commence le glissement de l'objet.],
  scaled-include(path("media/frottement-traction.typ"), width: 85%),
)<fig:friction-coefficients>

Il est possible de représenter la loi de Coulomb par un cône de frottement (@fig:friction-cone).
Tant que le vecteur force de la réaction du sol est à l'intérieur du cône, l'objet ne bouge pas; c'est un frottement statique.
Lorsque la résultante (vecteur vertical + vecteur horizontal) atteint le bord du cône, l'objet bouge.
Pendant le glissement, le vecteur reste sur le bord d'un cône un peu plus étroit, car le coefficient de frottement #coefficient-cinetique.name est plus faible que le coefficient statique ($mu_(#coefficient-cinetique.symbol) < mu_s$).
L'évasement du cône représente le coefficient de friction.
Par exemple, pour un coefficient de $1.0$, ce qui signifie que l'objet ne glissera pas tant que la force horizontale restera inférieure à la force verticale, le demi-angle du cône sera de #to-degree(45).
Si le coefficient de frottement augmente, le cône devient plus évasé et inversement.
Le @tab:friction-coefficient-values présente quelques valeurs de coefficients de frottement.

#figure(
  caption: [
    La réaction du sol reste dans le cône de frottement, dont l'ouverture dépend du coefficient de frottement ($tan theta = mu$).
    Si la réaction touche les bords du cône, il y a glissement.
  ],
  scaled-include(path("media/cone-frottement.typ"), width: 50%),
)<fig:friction-cone>


#figure(
  caption: [Exemples de coefficients de frottement selon la nature du contact (valeurs indicatives, surfaces sèches; elles varient selon l'état des surfaces).],
  align(center, table(
    columns: 3,
    align: horizon,
    [Contacts],
    [Coefficient de frottement\ statique],
    [Coefficient de frottement\ #coefficient-cinetique.name],

    [Acier --- acier], [$0.7$], [$0.5$],
    [Bois --- bois], [$0.3$], [$0.2$],
    [Garniture de frein --- acier], [$0.4$], [$0.3$],
    [Caoutchouc --- bitume], [$0.9$], [$0.7$],
  )),
)<tab:friction-coefficient-values>


#interesting-note[
  *Question*
  #set-question-section("frottement")
  #multiple-choice(
    [
      Un livre repose sur une table que l'on incline petit à petit.
      Tant que le livre est immobile, quel est le frottement qui intervient?
    ],
    (
      MultipleChoiceAnswer([Frottement statique], is-right: true),
      MultipleChoiceAnswer([Frottement #coefficient-cinetique.name]),
    ),
  )
  #multiple-choice(
    [
      Quel est le frottement qui permet à une personne de marcher sur une surface rugueuse sans glisser?
    ],
    (
      MultipleChoiceAnswer([Frottement statique], is-right: true),
      MultipleChoiceAnswer([Frottement #coefficient-cinetique.name]),
    ),
  )
  #multiple-choice(
    [
      Dans quel sens ce frottement est-il dirigé?
    ],
    (
      MultipleChoiceAnswer([Vers l'avant], is-right: true),
      MultipleChoiceAnswer([Vers l'arrière]),
    ),
  )

  *Réponses*
  #block(answers("frottement"))

  Pour les deux premières questions, comme il n'y a pas de glissement, on parle de frottement statique.

  Pour la troisième question, il faut d'abord remarquer que la musculature pousse le pied vers l'arrière, contre le sol.
  Sans frottement, le pied glisserait donc vers l'arrière (comme sur la glace).
  Le frottement s'oppose à ce glissement : il est dirigé vers l'avant, et c'est lui qui propulse la personne (@fig:walking-friction-forward).

  #figure(
    caption: [Lors de la poussée, le pied pousse le sol vers l'arrière; le frottement du sol sur le pied est dirigé vers l'avant et propulse la personne.],
    scaled-include(path("media/marche-frottement.typ"), width: 60%),
  )<fig:walking-friction-forward>
]

Comment les patrons de marche et de course s'adaptent-ils à la glace?
Pourquoi?

Commençons par le pourquoi: le coefficient de frottement statique entre la semelle (caoutchouc) et le revêtement des chaussées et des trottoirs (bitume ou asphalte) est plus important que celui entre la semelle et la glace.
De ce fait, les risques de glisser sont plus importants sur la glace, puisqu'on glisse lorsque la force antéropostérieure devient égale au produit du coefficient de frottement statique par la force d'action verticale du pied sur le sol.
En d'autres termes, on glisse sur la glace dès lors qu'on cherche à produire trop de force vers l'avant (période de réception) ou vers l'arrière (période de poussée) alors que l'appui n'est pas chargé, par exemple lorsque notre poids est encore sur l'autre pied.
La technique consiste alors à faire de plus petits pas, pour réduire l'intensité de la force antéropostérieure, et à marcher les pieds à plat, pour limiter l'impact du talon en grande enjambée et la poussée jusqu'au bout des orteils, périodes où la force verticale serait trop faible pour éviter le glissement (@vid:running-on-ice).

#video-figure(
  caption: [Exemple de course normale et de course sur la glace.],
  url: "https://www.youtube.com/watch?v=sFhoDQbWlk4",
)<vid:running-on-ice>

== Aérodynamique
Dans ces sections concernant la #link("https://fr.wikipedia.org/wiki/Dynamique_des_fluides")[dynamique des fluides], nous nous intéressons spécifiquement aux forces générées par l'air et l'eau.
La dynamique des fluides repose également sur des équations qui sont tirées de l'expérience.
De nombreuses mesures sont indispensables dans cette branche de la mécanique pour avoir une idée précise des caractéristiques #link("https://fr.wikipedia.org/wiki/Aerodynamique")[aérodynamiques] ou hydrodynamiques d'un objet.
Par exemple, des essais sont effectués en soufflerie pour mesurer l'aérodynamisme des nouvelles voitures, et en bassin de carènes pour les coques de bateau.
En Formule 1, le règlement limite le temps passé en soufflerie afin de ne pas avantager les grosses écuries qui bénéficieraient de plus d'informations pour optimiser la forme des voitures.
Depuis 2021, ce temps (ainsi que celui de simulation numérique) est même attribué selon le classement : les écuries les mieux classées en ont moins.

L'aérodynamique est une branche de la dynamique des fluides qui porte sur la compréhension et l'analyse des écoulements d'air et de leurs effets sur les éléments solides qu'ils environnent.
En aérodynamique, on peut répondre à plusieurs questions sur des phénomènes ou objets qui nous entourent quotidiennement:
- Comment un avion vole-t-il?
- Qu'est-ce qu'une forme aérodynamique?
- Pourquoi une balle de golf a-t-elle des creux?
- Comment donner un effet à un ballon de soccer pour changer sa trajectoire aérienne?
- Quel est l'avantage de courir en peloton?

Le premier concept à comprendre est celui de #link("https://fr.wikipedia.org/wiki/Vitesse_relative")[vitesse relative].
La vitesse relative du fluide par rapport à l'objet dépend à la fois de la vitesse du fluide (vitesse du vent ou du courant) et de la vitesse de déplacement de l'objet.
On s'en rend facilement compte en courant avec ou sans vent.
Quand je cours à #qty[5][m/s] alors que le temps est calme (#ie, sans vent), je ressens un vent apparent du simple fait que je me déplace à une certaine vitesse dans le fluide.
La vitesse relative sera de #qty[5][m/s].
Si, à présent, je cours avec un vent de face de #qty[4][m/s], j'ai l'impression d'un vent plus important.
La vitesse relative devient $4 + 5 = #qty[9][m/s]$.
Au contraire, si le vent souffle dans le dos, le vent ressenti est moindre.
La vitesse relative sera dans ce cas $5 - 4 = #qty[1][m/s]$.

Calculer la vitesse relative revient à calculer la différence de vitesse entre l'objet et le fluide.
Attention, les vitesses sont des grandeurs vectorielles; ainsi, si je cours avec un vent de face, ma vitesse est positive et celle du vent, négative ($5 - (-4) = 5 + 4 = #qty[9][m/s]$), ou l'inverse.
Une soufflerie est basée sur le concept de vitesse relative.
Plutôt que de déplacer un objet à grande vitesse dans un fluide, l'idée est de garder l'objet fixe et de créer du vent de façon contrôlée.
L'effet aérodynamique est le même, mais il faut beaucoup moins d'espace pour atteindre des vitesses relatives importantes, ce qui permet de mesurer facilement les efforts occasionnés par le fluide.

=== L'effet Bernoulli ou comment faire voler un avion
Grâce à leur forme spécifique, les ailes d'un avion profitent d'un effet de portance dans le fluide, c'est-à-dire que l'écoulement d'air va générer une force perpendiculaire à l'écoulement pour permettre le vol de l'avion.
Pour un avion, l'aile est presque parallèle à l'écoulement : cette force est donc aussi presque perpendiculaire à l'aile.
Ce n'est pas forcément le cas dans le sport (#eg, sauteur à ski, pale de kayak), où l'angle entre la surface et l'écoulement peut être important.
Illustrons cet effet, appelé couramment effet Bernoulli, par un schéma très simple (@fig:wing-lift-bernoulli).
L'aile est profilée et inclinée de sorte que l'air qui passe au-dessus (extrados) est dévié et accéléré, tandis que celui qui passe en dessous (intrados) est ralenti.
Selon le principe de Bernoulli, là où l'air va plus vite, la pression est plus faible : il se crée une basse pression sur le dessus de l'aile et une pression plus élevée en dessous.
L'aile est alors "aspirée" vers le haut.
Notons que, contrairement à une idée répandue, les deux filets d'air n'arrivent pas en même temps à l'arrière de l'aile; celui du dessus arrive même avant.

#figure(
  caption: [L'aile d'avion produit de la portance lorsqu'elle se déplace dans un fluide : l'air s'écoule plus vite sur le dessus (basse pression) que sur le dessous.],
  scaled-include(path("media/aile-portance.typ"), width: 85%),
)<fig:wing-lift-bernoulli>

On parle alors d'une force de #link("https://fr.wikipedia.org/wiki/Portance")[portance].
Cette force agit perpendiculairement à la direction de l'écoulement.
Une autre force aérodynamique agit quant à elle dans la direction de l'écoulement (résistance au déplacement) et s'appelle force de #link("https://fr.wikipedia.org/wiki/Trainée")[trainée].
Ces forces peuvent être estimées par des équations de la forme:
$
  R = 1/2 times rho times C times S times v^2
$
où $rho$ représente la #link("https://fr.wikipedia.org/wiki/Masse_volumique")[masse volumique] de l'air (#qty[1.204][kg / m^3] à #to-degree(20)C contre #qty[1.293][kg / m^3] à #to-degree(0)C), $C$ le coefficient de trainée ou de portance, $S$ la surface de référence $[#unit[m^2]]$ (pour la trainée, la surface vue par l'écoulement, également appelée surface frontale; pour la portance, la surface de l'aile, ou surface alaire), et $v$ la vitesse relative $[#unit[m / s]]$.
Il faut tout d'abord noter que la vitesse relative est au carré, ce qui veut dire que si la vitesse est multipliée par $2$ (#eg, de $50$ à $#qty[100][km/h]$), la résistance sera multipliée par $4$.
C'est ce qui explique principalement que l'on consomme plus de carburant quand on roule vite pour parcourir la même distance (le rendement du moteur intervient également).
La masse volumique $[#unit[kg / m^3]]$ de l'air est quant à elle influencée par l'altitude.
Ainsi, des performances plus élevées peuvent être atteintes en altitude (#eg, Mexico), notamment dans les courses de courte distance, où la filière aérobie entre peu en jeu.
Le coefficient de trainée ou de portance est une caractéristique intrinsèque du profil.
Le coefficient de trainée est noté $C_x$, car la trainée agit dans la dimension horizontale, alors que celui de portance est noté $C_z$, car la portance agit dans la dimension verticale.
Cette notation vient de l'aéronautique : dans le sport, la portance est simplement perpendiculaire à l'écoulement et peut être horizontale (#eg, effet Magnus sur une balle frappée avec un effet latéral, pale de kayak).

Le produit de la surface de référence par le coefficient ($C_x S$) est déterminé en soufflerie: une turbine envoie un écoulement laminaire d'air à une vitesse contrôlée.
L'objet (#eg, skieur, cycliste sur son vélo, voiture) est fixé au sol, et les forces de réaction du sol sont mesurées à l'aide de plateformes de force.
On mesure ainsi les forces de portance et de trainée (@fig:lift-drag-resultant) pour différentes vitesses de vent, et, connaissant la masse volumique de l'air, il est possible de déterminer le produit de la surface par le coefficient.


#figure(
  caption: [Le déplacement dans un fluide provoque une force de portance et une force de trainée, dont la somme est la force aérodynamique résultante.],
  scaled-include(path("media/portance-trainee.typ"), width: 75%),
)<fig:lift-drag-resultant>

Pour augmenter la vitesse relative, et par conséquent la force de portance, les avions décollent généralement face au vent.

=== Trainée de forme
Des variations brutales de la forme de l'objet entrainent des turbulences et, par conséquent, une résistance supplémentaire; c'est la trainée de forme.
Entre un cube, une boule et un profil en goutte d'eau (de même surface frontale), la trainée de forme passe de $100%$ à $50%$, puis à $5%$ (@fig:shape-drag-comparison).
Ainsi, la forme a un effet très important sur la résistance aérodynamique.
C'est cet aspect qui permet de qualifier un objet de forme plus ou moins aérodynamique.


#figure(
  caption: [
    La forme de l'objet a une grande influence sur la résistance aérodynamique ou hydrodynamique.
    Pour une même surface frontale, la trainée de forme d'une goutte d'eau n'est que de $5%$ de celle d'un cube.
  ],
  scaled-include(path("media/trainee-forme.typ"), width: 85%),
)<fig:shape-drag-comparison>

Dans les activités de lancer en athlétisme, notamment le lancer de disque, la position de l'engin en phase aérienne a une importance majeure sur la performance.
Il faut que le disque se déplace à plat dans l'écoulement pour réduire la force de trainée, mais un léger angle favorise la portance.

==== La posture en cyclisme
Le produit $C_x S$ en cyclisme est fortement modifié par la posture du cycliste sur le vélo (@fig:cyclist-postures-drag).
Pour une position traditionnelle, avec les bras tendus, le produit est d'environ $0.4$.
Si on applique l'équation de la force de trainée à une vitesse de #qty[10][m/s] (attention à exprimer la vitesse en unités du Système international), on obtient alors $R = 1/2 times 1.204 times 0.4 times 10^2 = #qty[24.08][N]$.
Lorsque le tronc se courbe vers l'avant et que les bras fléchissent, le produit descend à $0.35$ voire $0.3$ si les coudes sont posés en avant du guidon.
À l'extrême, en position de contre-la-montre avec un casque profilé, le $C_x S$ prend une valeur proche de $0.25$.

#figure(
  caption: [Plus le cycliste s'abaisse et s'allonge sur son vélo, plus le produit $C_x S$, et donc la force de trainée, diminue.],
  scaled-include(path("media/cycliste-postures.typ"), width: 90%),
)<fig:cyclist-postures-drag>

==== La balle de golf
La forme de la balle de golf, avec ses creux, est très complexe.
Il est presque plus facile de simuler avec précision les écoulements autour d'un avion qu'autour d'une balle de golf.
À l'époque où la balle était lisse, les joueurs se sont rendu compte que les balles abimées allaient plus loin.
Il existe aujourd'hui de nombreux brevets quant à la répartition, au nombre et à la forme des creux pour augmenter la performance en termes de distance parcourue.
Les creux rendent turbulente la fine couche d'air qui frotte sur la balle (la couche limite); plus énergique, elle reste collée plus longtemps à la surface et ne se détache que plus loin vers l'arrière.
Le sillage (zone de basse pression derrière la balle) est alors plus petit et la trainée diminue, ce qui favorise une plus longue trajectoire aérienne.

==== Dépense énergétique en course
Dans d'autres activités où les vitesses sont moindres, la résistance aérodynamique ne doit pas être négligée.
En sprint (#qty[100][m]) par exemple, $13%$ du travail ou de la dépense énergétique est dû à la résistance de l'air.
Lorsque la vitesse diminue, comme au marathon, cette valeur chute à environ $7.5%$, et une économie d'énergie de $6.5%$ est observée lorsqu'on court à l'intérieur du peloton.
En cyclisme à haut niveau, la trainée d'un cycliste au cœur du peloton peut descendre à $5$ à $10%$ de celle d'un coureur isolé.
La stratégie d'équipe en cyclisme consiste à se relayer en tête du peloton pour que les coéquipiers fournissent moins d'effort.

=== Trainée de surface
Ces exemples étaient liés à la trainée de forme.
Il existe également la trainée de surface, qui est due à la viscosité de l'air qui "colle" à la surface.
Les couches proches de la surface sont ralenties et frottent contre les suivantes, ce qui entraine une dépense d'énergie, donc une résistance supplémentaire.
L'épaisseur de fluide ralenti s'appelle la #link("https://fr.wikipedia.org/wiki/Couche_limite")[couche limite].
Afin de réduire cette trainée de surface, les matériaux utilisés dans les équipements sportifs ont évolué, comme en patinage de vitesse, en ski de descente ou en natation, puisque cette trainée existe également dans l'eau.

=== L'effet Magnus
Dans le chapitre sur la chute libre, nous avons montré, en partant du principe fondamental de la dynamique, que la vitesse horizontale était constante.
Le poids est la seule force appliquée sur le système et, comme sa direction est verticale, aucune force n'agit sur la composante horizontale; la vitesse horizontale reste donc inchangée jusqu'au contact avec le sol ou une autre partie de l'environnement.
Dès lors que l'on considère les frottements aérodynamiques, les choses deviennent plus complexes, mais on peut alors expliquer pourquoi, en parachutisme, le sauteur atteint une vitesse limite: la résistance aérodynamique (force de trainée, car l'écoulement est vertical) s'oppose au poids, de telle sorte que la somme des forces extérieures devient nulle et que le sauteur conserve sa vitesse.
En jouant sur sa posture, et donc en modifiant son $C_x S$, il peut modifier sa vitesse jusqu'à retrouver une vitesse stable.

Un autre phénomène observable est #link("https://fr.wikipedia.org/wiki/Effet_Magnus_et_turbulence_dans_le_football")[l'effet Magnus]: la trajectoire d'une frappe au soccer s'incurve en fin de course, ce qui permet par exemple d'éviter un mur lors d'un coup de pied arrêté (@fig:magnus-free-kick-trajectory et @vid:magnus-effect-demo).


#figure(
  caption: [
    L'effet Magnus permet de modifier la trajectoire d'un ballon.
    Frappé avec une rotation, le ballon part presque en ligne droite (étape turbulente) puis sa trajectoire s'incurve en fin de course (étape laminaire), ce qui lui permet de contourner le mur.
  ],
  scaled-include(path("media/effet-magnus-soccer.typ"), width: 50%),
)<fig:magnus-free-kick-trajectory>
#video-figure(
  caption: [Démonstration de l'effet Magnus dans divers contextes.],
  url: "https://www.youtube.com/watch?v=2OSrvzNW9FE",
)<vid:magnus-effect-demo>

Ce changement de trajectoire implique une force et, comme le ballon n'est en contact qu'avec l'air, c'est une force aérodynamique.
L'explication est la suivante:
le ballon décolle avec une rotation d'axe vertical dans le sens direct (sens inverse des aiguilles d'une montre) et un vecteur vitesse vers la droite pour éviter le mur formé par les joueurs adverses.
Sans les forces dues à l'écoulement aérodynamique, le ballon passerait à côté du but.
Dans une première phase, où la vitesse du ballon est très élevée, l'écoulement du fluide autour du ballon est #link("https://fr.wikipedia.org/wiki/Turbulence")[turbulent].
À ce moment, le fluide ralentit le ballon, mais l'écoulement est trop instable et désordonné pour que la rotation du ballon sur lui-même puisse modifier sa trajectoire.
Lorsque la vitesse du ballon diminue, la couche limite redevient #link("https://fr.wikipedia.org/wiki/%C3%89coulement_laminaire")[laminaire].

Une différence de vitesse du fluide se crée alors entre le côté gauche et le côté droit du ballon (vue de dessus).
La vitesse du fluide s'ajoute à la vitesse de rotation.
Ainsi, la vitesse à gauche devient plus importante et celle à droite est réduite.
Comme pour l'aile d'avion, une différence de pression se crée entre les deux côtés du ballon, et une force dirigée de la droite (haute pression) vers la gauche (basse pression) agit sur le ballon (@fig:magnus-pressure-difference).
Le ballon voit sa vitesse initiale vers la droite diminuer puis, au bout de quelques instants, cette vitesse devient dirigée vers la gauche pour prendre la direction du but.

#figure(
  caption: [L'effet Magnus provient de la rotation de la balle sur elle-même qui crée des variations de pression et une force des hautes vers les basses pressions (ballon vu de dessus, qui avance vers le haut).],
  scaled-include(path("media/effet-magnus-pression.typ"), width: 70%),
)<fig:magnus-pressure-difference>

Il est à noter qu'une rotation d'une balle ou d'un ballon va également avoir des conséquences sur la trajectoire lors du rebond.
Cet aspect ne dépend pas des forces aérodynamiques, mais de la force de frottement au point de contact : la rotation fait glisser la balle sur le sol, et ce frottement modifie sa vitesse et sa rotation pendant la phase de contact.
Ces changements de trajectoire sont illustrés à la @fig:spin-bounce-trajectory :

#figure(
  caption: [
    Lors de la phase de contact, la rotation d'une balle sur elle-même entraine des changements de direction.
    Le rebond sans rotation est en pointillé.
  ],
  scaled-include(path("media/rebond-rotation.typ"), width: 75%),
)<fig:spin-bounce-trajectory>

== Flottaison
Avant d'aborder les résistances hydrodynamiques qui nous ralentissent dans nos déplacements mais permettent également au nageur ou au kayakiste d'avancer, nous allons présenter les aspects mécaniques associés à la flottaison d'un corps.

Selon le principe de la poussée d'#link("https://fr.wikipedia.org/wiki/Archim%C3%A8de")[Archimède]:
#quote[
  tout corps plongé dans un fluide au repos, entièrement mouillé par celui-ci ou traversant sa surface libre, subit une force verticale dirigée de bas en haut et opposée au poids du volume de fluide déplacé ($V$); cette force est appelée poussée d'Archimède ($arrow(P)_A$).]
$
  arrow(P)_A = - rho V arrow(g).
$

La masse d'un objet peut se calculer comme le produit de son volume ($V$) par sa #link("https://fr.wikipedia.org/wiki/Masse_volumique")[masse volumique] ($rho$).
Dans le cadre de la poussée d'Archimède, ce n'est pas la masse de l'objet qui intervient, mais celle du fluide déplacé (l'eau, dans cette partie sur l'hydrodynamique).
Il en serait de même dans l'air pour faire "flotter" une montgolfière.
Pour obtenir le poids du volume de fluide déplacé, il suffit alors de la multiplier par le vecteur gravité (vecteur accélération vertical, dirigé vers le bas et d'intensité #qty[9.81][m / s^2]).
Il faut ensuite prendre l'opposé de l'expression pour obtenir une force dirigée vers le haut.

En analysant les unités des paramètres impliqués dans cette expression: masse volumique $[#unit[kg / m^3]]$, volume $[#unit[m^3]]$ et accélération gravitaire $[#unit[m / s^2]]$, la poussée d'Archimède a pour unité (après simplification) $[#unit[kg m / s^2]]$, ce qui correspond à des newtons (puisque #qty[1][N] = #qty[1][kg m / s^2]).
La poussée d'Archimède est bien une force.

Pour faciliter la compréhension, prenons l'exemple simple de quatre cubes de bois de #qty[10][cm] de côté et d'essences différentes: balsa (masse volumique $rho = #qty[100][kg / m^3]$), sapin ($rho = #qty[500][kg / m^3]$), olivier ($rho = #qty[1000][kg / m^3]$) et gaïac ($rho = #qty[1400][kg / m^3]$).

Comment flottent ces cubes?
Divisons cette question en deux expériences: que se passe-t-il lorsque je pose ces cubes à la surface de l'eau, et que se passe-t-il si je les plonge dans l'eau?

_Que se passe-t-il lorsque je pose ces cubes à la surface de l'eau?_ (@fig:archimedes-cubes A et B)
Il faut calculer successivement le volume, la masse et le poids de chaque cube, puis déterminer l'intensité de la poussée d'Archimède nécessaire à l'équilibre.
Le volume ($V$) se calcule comme le produit de la longueur par la largeur par la hauteur ou, dans le cas précis du cube, comme le côté à la puissance 3 (#ie, au cube): $V = 0.1^3 = #qty[0.001][m^3]$.
Le volume est le même pour les quatre cubes.

Leur masse diffère, car ils n'ont pas la même masse volumique; elle est égale au produit de leur volume par leur masse volumique: $m = rho times V$.
Nous obtenons des masses de $m_"balsa" = #qty[0.1][kg]$, $m_"sapin" = #qty[0.5][kg]$, $m_"olivier" = #qty[1.0][kg]$ et $m_"gaïac" = #qty[1.4][kg]$ pour les quatre cubes de bois différents.
Il est alors facile de calculer l'intensité du poids en multipliant par l'accélération de gravité #qty[-9.81][m / s^2].
Pour obtenir l'équilibre du cube dans l'eau, nous appliquons le principe fondamental de la dynamique, selon lequel la somme des forces appliquées sur le cube, le poids $arrow(W)$ et la poussée d'Archimède ($arrow(P)_A$), est égale à la masse fois l'accélération, soit un vecteur nul dans notre cas d'équilibre (#ie, sans accélération):
$
  arrow(W) + arrow(P)_A = arrow(0) "ou" \
  arrow(W) = -arrow(P)_A.
$
En développant les expressions du poids et de la poussée d'Archimède
$
  arrow(W) = m arrow(g) "et" arrow(P)_A = -rho_"eau" V_I arrow(g),
$
avec $m$ la masse de l'objet, $rho_"eau" = #qty[1000][kg / m^3]$ la masse volumique de l'eau (un mètre cube d'eau a une masse de 1 tonne) et $V_I$ le volume d'eau déplacé (en d'autres mots, le volume immergé) --- paramètre qui va nous mener à la solution --- l'expression devient:
$
  m_"cube" arrow(g) & = rho_"eau" V_I arrow(g) \
           m_"cube" & = rho_"eau" V_I.
$
Sachant que $rho = m / V$ ou $m = rho V$, on peut réécrire l'expression précédente en fonction du volume du cube ($V_"cube"$):
$
  rho_"cube" V_"cube" = rho_"eau" V_I \
  V_I = rho_"cube" / rho_"eau" V_"cube"
$
Si le volume immergé ($V_I$) est plus grand que le volume de l'objet ($V_"cube"$), alors celui-ci coule.
Au contraire, si le volume immergé est plus petit, l'objet flotte.

Dans le premier cas (cube de balsa, bois très léger), nous avons:
$
  V_I = rho_"cube" / rho_"eau" V_"cube" = 100 / 1000 times 0.001\
  V_I = #qty[0.0001][m^3] "ou" V_I = 10% V_"cube".
$
Le volume déplacé pour obtenir l'équilibre correspond donc à 1/10 du volume du cube.
Seul 1/10 du cube (sa partie inférieure) doit être immergé pour que le cube flotte.
Pour le second cube, le volume immergé devient $V = #qty[0.0005][m^3]$, soit la moitié du cube.
Le troisième doit être complètement immergé pour flotter.
Quant au dernier, le volume immergé devrait être égal à $V_I = #qty[0.0014][m^3]$, soit un volume supérieur au volume du cube.
Ce cas est impossible; le cube va simplement couler et ne trouvera l'équilibre qu'au contact du fond, grâce à l'apparition de la force de réaction.


_Que se passe-t-il si je les plonge dans l'eau?_ (@fig:archimedes-cubes C)
Dans ce cas où les cubes sont tous immergés au milieu de l'eau, la poussée d'Archimède est la même pour tous, puisque leur volume ($V_"cube"=0.001$) est équivalent:
$
  arrow(P)_A = V_"cube" times rho_"eau" times g \
  arrow(P)_A = 0.001 times 1000 times 9.81 = #qty[9.81][N].
$
Selon son poids (seconde force externe), chaque cube va avoir une accélération vers le haut (cubes 1 et 2, qui remontent à la surface, car $arrow(W) < P_A$), aucune accélération (cube 3, qui reste au milieu de l'eau, car $arrow(W) = P_A$) ou une accélération vers le fond (cube 4, qui retourne au contact du fond, où la force de réaction vient l'équilibrer, car $arrow(W) > P_A$).

C'est ce qui se produit lorsqu'on cherche à enfoncer une planche de natation sous l'eau pour s'assoir dessus: très peu dense, celle-ci a un poids bien inférieur à la poussée d'Archimède qu'elle subit une fois immergée, ce qui propulse la personne vers le haut avant que la planche revienne en équilibre à la surface de l'eau.

#figure(
  caption: [
    Quatre cubes de bois de même volume mais de masses volumiques différentes (A).
    Posés à la surface de l'eau, ils s'enfoncent jusqu'à ce que la poussée d'Archimède compense leur poids, sauf le dernier, qui coule (B).
    Plongés dans l'eau, ils subissent tous la même poussée d'Archimède; selon leur poids, ils remontent, restent en place ou coulent (C).
  ],
  scaled-include(path("media/cubes-archimede.typ"), width: 100%),
)<fig:archimedes-cubes>

Pour savoir si un corps flotte dans l'eau, il suffit de calculer sa #link("https://fr.wikipedia.org/wiki/Densit%C3%A9")[densité].
Contrairement à la masse volumique en kg/m#super[3], la densité est une valeur sans unité égale au rapport entre la masse volumique d'un corps et celle de l'eau (#qty[1000][kg / m^3]) pour les solides et les liquides, ou celle de l'air pour les gaz.
Si la densité est inférieure à $1$, le corps flotte; si elle est égale à $1$, il reste en équilibre dans l'eau; et il coule si sa densité est supérieure à $1$.


Pourquoi le corps humain flotte-t-il plus ou moins bien?

Il existe des facteurs intrinsèques au corps humain (#ie, la densité des tissus et également la respiration) et des facteurs extrinsèques (température et composition de l'eau).
Voici un petit tableau (@tab:human-tissue-density) qui récapitule la densité des tissus humains:

#figure(caption: [Exemples de densités des tissus humains.], align(center)[#table(
    columns: 2,
    [Tissu], [Densité],
    [Graisse], [$0.90$--$0.95$],
    [Muscle], [$1.04$--$1.05$],
    [Os], [$1.4$--$1.9$],
    [Eau], [$1.0$],
  )
])<tab:human-tissue-density>

En regardant les densités, on peut déduire que le squelette et les muscles coulent, alors que la graisse flotte.
La densité globale du corps humain se situe en moyenne à $0.985$; par conséquent, il flotte.
Bien entendu, une personne avec plus de tissu adipeux flottera mieux qu'une personne maigre.

La respiration modifie le volume du corps; lors de l'inspiration surtout, la densité globale du corps diminue (de $0.985$ à $0.945$), puisque la masse volumique de l'air est faible par rapport à celle des autres constituants.
De ce fait, le corps flotte mieux.
Au contraire, la densité monte à $1.025$ après une expiration forcée; de ce fait, le corps aura tendance à couler.

#figure(
  caption: [Un corps plongé dans l'eau tourne jusqu'à ce que le poids et la poussée d'Archimède s'alignent verticalement pour obtenir l'équilibre des moments.],
  scaled-include(path("media/flottaison-rotation.typ"), width: 85%),
)<fig:floating-body-rotation>

Le plus souvent, le corps humain flotte.
Toutefois, le volume immergé peut être très proche du volume total, ce qui ne permet pas de respirer facilement.
Parfois, seul un petit volume reste hors de l'eau, ce qui oblige à mettre la tête en arrière pour avoir le nez hors de l'eau.
Selon la répartition des masses et des volumes, le corps va trouver une posture d'équilibre différente.
En effet, le point d'application du poids (#ie, le centre de gravité) et celui de la poussée d'Archimède (#ie, le centre géométrique du volume immergé) peuvent ne pas être alignés.
Cela entraine des moments de force qui font tourner le corps jusqu'à obtenir l'équilibre en rotation (@fig:floating-body-rotation).
La position en étoile, avec les jambes écartées et les bras dans le prolongement du corps, a pour objectif de déplacer le centre de masse vers la tête et ainsi de rapprocher le centre de masse de celui du volume, pour que le corps puisse rester horizontal.

Les accessoires tels que les bouées, les gilets de sauvetage ou les planches de natation sont constitués de matériaux de très faible masse volumique pour faciliter la flottaison.
Un bateau, bien que constitué d'un métal qui coulerait sous forme de plaque (#qty[7850][kg/m^3]), flotte, car sa coque forme un grand volume partiellement rempli d'air, dont la densité globale est finalement inférieure à $1$.

== Hydrodynamique
La résistance hydrodynamique est décrite par des équations proches de celles de la résistance aérodynamique, où la vitesse relative dans le fluide est élevée au carré.
On distingue le plus souvent une résistance visqueuse $R_V$ ou trainée (somme des résistances de frottement et de forme) et une résistance de vagues $R_W$ si l'objet évolue près de la surface de l'eau (#eg, un bateau ou un nageur).
C'est notamment pour cette raison que des lignes qui brisent les vagues séparent les concurrents en natation.
Ces deux résistances s'estiment au moyen des équations suivantes:
$
  R_V & = 1/2 times rho_"eau" times C_V times S times v^2 \
  R_W & = 1/2 times rho_"eau" times C_W times sigma / L times v^2
$
avec $rho_"eau"$ représentant la masse volumique de l'eau, $S$ la surface de référence, qui est en fait la surface mouillée#footnote[#link("https://guillemot-kayaks.com/kayak-design-terms") pour des détails sur la terminologie.] et $C_V$ le coefficient de viscosité.
Pour la résistance de vagues, on fait intervenir le coefficient de vagues $C_W$ et le rapport entre la section transversale maximale $sigma$ ou maitre-couple et la longueur à la flottaison $L$.#todo[Vérifier la formule de $R_W$ : avec $C_W$ sans unité, $sigma slash L$ (en m) ne donne pas des newtons.
  Vérifier la source ou préciser l'unité de $C_W$.]

De ce fait, plus la surface mouillée est grande, plus la trainée est importante, ce qui explique pourquoi les bateaux rapides se soulèvent à grande vitesse pour limiter cette surface de contact.
Pour réduire la résistance de vagues, il faut utiliser un bateau long.
Ces deux facteurs expliquent en grande partie la forme des coques des bateaux d'aviron et de kayak: très longues (la longueur d'un K1 de course en ligne est de #qty[5.20][m]) et très étroites pour avoir une faible surface mouillée, ce qui rend ces embarcations très instables, mais rapides, contrairement à une barque, par exemple.

=== En natation?
Quelles sont les conséquences de ces résistances en natation?
Tout d'abord, il faut avoir le corps allongé pour réduire au maximum le maitre-couple et augmenter la longueur à la flottaison.
Les combinaisons en polyuréthane, interdites depuis 2010, ont permis d'améliorer les performances en offrant moins de frottement que la peau, réduisant ainsi la valeur du coefficient de viscosité, qui dépend à la fois de la forme et de la nature de la surface en contact avec l'eau.

Outre ces forces de résistance, le nageur peut avancer en produisant dans l'eau des forces qui sont des résistances visqueuses orientées dans son sens de déplacement.
Comme le corps se déplace vers l'avant, par exemple à #qty[2][m / s], la main doit, par rapport au corps, se déplacer plus vite vers l'arrière, par exemple à #qty[-4][m / s], pour pouvoir créer une force hydrodynamique.
Plus le nageur va vite, plus ses mouvements doivent être rapides pour compenser; ainsi, la fréquence gestuelle augmente avec la performance.
Ensuite, la main et l'avant-bras offrent un maitre-couple important s'ils sont orientés face au déplacement.
C'est pourquoi le nageur va entrer sa main, poignet fléchi, dans l'eau pour créer une résistance.
Des mouvements en forme de spirale lors de la nage libre permettent de solliciter des masses d'eau qui sont moins en mouvement et ainsi d'obtenir une plus grande vitesse relative.
Enfin, de par sa forme profilée, la main peut créer des forces de portance à l'image de l'aile d'avion.
Ces deux idées (trajectoires en spirale et portance de la main, popularisées par Counsilman dans les années 1970) ont toutefois été nuancées depuis : les travaux actuels attribuent l'essentiel de la propulsion à la trainée de la main et de l'avant-bras, la portance ne jouant qu'un rôle secondaire.
La natation est un geste très technique et à aucun moment le nageur ne "prend appui dans l'eau".
Sa main va plus ou moins avancer ou reculer selon la force propulsive qu'il produit!

=== Évolution des pales en kayak
La pale plate en canoë ou kayak produit une force propulsive uniquement lorsqu'elle se déplace d'avant en arrière dans l'eau.
Son déplacement vers l'extérieur ne crée pas de résistance, puisque la pale n'offre alors pas de surface.
En canoë, cette forme est suffisante, car le céiste peut produire de grandes amplitudes de mouvement en penchant son tronc vers le genou de la jambe avant, puis en se redressant.
Par contre, en kayak, cette forme impose une trajectoire très proche de la coque, et le kayakiste, qui tient sa pagaie à deux mains, se retrouve "coincé" dès lors que sa main dépasse sa hanche.
La pale est proche de la verticale, ce qui est efficace en matière de surface propulsive, mais le kayakiste n'est pas capable de poursuivre son geste; la pale se retrouve sans vitesse et va créer plus de résistances que de force propulsive.
Le kayakiste doit alors sortir la pale de l'eau et enchainer avec le coup de pagaie du côté opposé.

#figure(
  caption: [
    Kayak vu de dessus.
    La pale plate (à gauche) ne produit une force propulsive (sa trainée) qu'en reculant le long de la coque.
    La pale creuse (à droite) peut aussi s'écarter de la coque : sa trainée et sa portance se combinent en une force propulsive dirigée vers l'avant.
  ],
  scaled-include(path("media/pales-kayak.typ"), width: 60%),
)<fig:kayak-flat-vs-curved-blade>

La pale creuse, qui reprend le principe de l'aile d'avion, est plus efficace en kayak (@fig:kayak-flat-vs-curved-blade).
La pale creuse permet de créer une force propulsive lors de ses déplacements vers l'arrière et vers l'extérieur.
Lors de déplacements latéraux, les flux d'eau en avant et en arrière de la pale n'ont pas la même vitesse, ce qui crée une différence de pression propice à la création d'une force propulsive.
Le kayakiste peut alors poursuivre son geste en déplaçant la pale vers l'extérieur.
Les muscles rotateurs du tronc participent ainsi activement à la cinématique de la pale.
