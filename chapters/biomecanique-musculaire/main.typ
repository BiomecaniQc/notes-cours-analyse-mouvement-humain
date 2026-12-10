#import "../../common/lib.typ": *
#import "media/configurations-musculaires.typ": muscle-icon


= Biomécanique musculaire
#learning-objectives((
  "La force musculaire dépend de la configuration des muscles",
  "La force musculaire dépend de l'étirement du muscle et de sa vitesse de contraction",
))


== Introduction
L'analyse tridimensionnelle du mouvement humain à l'aide de systèmes d'analyse du mouvement et de plateformes de force permet de calculer la cinématique des articulations et les efforts articulaires.
Ensuite, on peut remonter aux puissances articulaires et à la dépense énergétique.
Lors de l'analyse de la dépense énergétique, le théorème de l'énergie cinétique a permis d'estimer le travail des forces internes, c'est-à-dire le travail effectué par les muscles, dont la contraction génère une force et le déplacement de son point d'application.
Une autre approche pour estimer la dépense énergétique mécanique a été d'intégrer au cours du temps les puissances articulaires (produit scalaire de la vitesse articulaire par le moment à l'articulation).
En restant simplement à ce niveau, déjà complexe à interpréter, on peut dire si une articulation travaille en concentrique ou en excentrique, établir des patrons moteurs généraux et en dégager de nombreuses applications, tant sur le plan clinique qu'ergonomique ou sportif.

Par une modélisation plus fine, on peut tenir compte des muscles, de leur action, de leur sollicitation et de leur contribution à la performance.
La modélisation musculaire, à l'interface de l'anatomie fonctionnelle, de la biomécanique et de la physiologie musculaire, apporte de nombreuses informations sur le fonctionnement des muscles et peut avoir des applications pédagogiques importantes.
Ce chapitre s'intéresse particulièrement à ces effecteurs du mouvement: les muscles.
En biomécanique, une analyse qui repose sur les activations musculaires est toujours plus complexe, car on ne peut pas mesurer directement les forces musculaires à l'aide de caméras vidéo et de plateformes de force.
La principale difficulté est que le système est redondant, c'est-à-dire qu'il y a plus de muscles qu'il n'en faut pour faire les mouvements.
Cette redondance rend le contrôle difficile; c'est par exemple ce que nous observons lors de l'apprentissage de la marche ou de tout geste sportif.
Il y a une infinité de solutions pour parvenir au même mouvement ou à la même performance sportive, et l'apprentissage va permettre de s'orienter vers telle ou telle solution.
Le biomécanicien a recours à un modèle pour estimer les coordinations musculaires et arriver à une compréhension plus fine du mouvement et de sa coordination.

== Généralités sur les muscles
=== Rôle et fonction des muscles
Tous les muscles ne nous intéressent pas dans l'analyse du mouvement.
Le système musculaire se divise en trois catégories: le muscle cardiaque, les muscles lisses, qui forment la paroi de certains organes internes, et les muscles squelettiques, reliés aux os pour permettre la mise en mouvement du squelette.
Les muscles squelettiques (appelés également muscles de la vie de relation) et le muscle cardiaque sont striés.
Toutefois, le cœur est à contraction involontaire pour la survie de tous.
Les muscles squelettiques, au nombre de plus de 600, représentent entre $40$ et $45%$ de la masse corporelle.
Lors de la contraction musculaire, le muscle produit une force qui tend à mettre des segments en rotation autour des articulations, selon ses origines et ses terminaisons.
En plus de cette production de force pour mettre en mouvement le squelette, les muscles servent aussi à protéger le squelette et certains organes internes.
La production de force n'entraine pas nécessairement de déplacement: elle peut simplement servir au maintien d'une posture (#eg, posture debout, assise ou acrobatique).
Lorsque ces forces augmentent ou se coordonnent pour engendrer une résultante non nulle, le mouvement s'initie.

La production de force d'un muscle et son effet sur le système squelettique dépendent de nombreux paramètres comme la configuration des muscles, les points d'insertion, le nombre de fibres en parallèle et en série ou encore son état (#ie, raccourcissement et vitesse de contraction) et son activation.
La contraction musculaire est en elle-même complexe et de nombreuses régulations contribuent au maintien des postures (réflexe myotatique avec les fuseaux neuromusculaires) et à la protection du muscle contre les blessures (réflexe myotatique inverse avec les organes tendineux de Golgi), tandis que d'autres boucles limitent la contraction des antagonistes lors de la contraction des agonistes (réflexe d'inhibition réciproque).
Ces contrôles et autorégulations permettent aussi bien le maintien de la posture (quasi statique) que des mouvements plus dynamiques allant de la locomotion à des mouvements balistiques.

=== Configuration des muscles
On distingue plusieurs configurations de muscles qui confèrent des propriétés mécaniques différentes (@tab:muscle-configuration-examples).
L'orientation des fibres dans le muscle modifie sa configuration et ses caractéristiques mécaniques.
Les fibres peuvent être parallèles à l'axe longitudinal du muscle ou être obliques selon un angle dit de pennation.

La force musculaire maximale dépend principalement du nombre de fibres en parallèle que l'on définit également comme la surface de section physiologique du muscle.
Cette surface s'obtient en coupant le muscle perpendiculairement à l'orientation de ses fibres.
La vitesse de contraction maximale tout comme l'amplitude de raccourcissement dépend, quant à elle, de la longueur des fibres musculaires, c'est-à-dire du nombre de sarcomères placés en série selon la direction de contraction du muscle.
Lorsque les fibres sont parallèles à l'axe longitudinal du muscle, elles sont généralement longues (plusieurs sarcomères en série) et peu nombreuses en parallèle.
Un tel muscle peut donc se raccourcir sur une grande amplitude, mais il ne produira pas beaucoup de force.
Au contraire, les muscles pennés ou bipennés peuvent produire plus de force mais ont une amplitude de raccourcissement plus faible (@fig:muscle-fiber-orientation).

#figure(
  scaled-include(path("media/configuration-fibres.typ"), width: 50%),
  caption: [L'orientation des fibres musculaires (muscle fusiforme versus penné) entraine plus ou moins de déplacement et de force lors de la contraction.],
)<fig:muscle-fiber-orientation>

Pour un volume égal, un muscle penniforme peut produire une force plus grande, mais son amplitude de raccourcissement sera plus faible comparativement à un muscle fusiforme.

#figure(caption: [Exemples de configurations musculaires.], align(
  center,
)[#table(
    columns: 3,
    align: horizon,

    [Configuration], [Représentation], [Exemples],
    [Parallèle], muscle-icon("parallele"), [Sartorius, droit de l'abdomen],
    [Fusiforme], muscle-icon("fusiforme"), [Biceps brachial],
    [Circulaire],
    muscle-icon("circulaire"),
    [Orbiculaires de la bouche\ et de l'œil],

    [Penniforme ou\ semi-penniforme],
    muscle-icon("penniforme"),
    [Long extenseur des orteils,\ semi-membraneux],

    [Bipenniforme], muscle-icon("bipenniforme"), [Droit fémoral],
    [En éventail], muscle-icon("eventail"), [Grand pectoral, temporal],
  )
])<tab:muscle-configuration-examples>

=== Production de force
Entrons de façon succincte dans la structure du muscle.
Le muscle est tout d'abord un complexe formé du corps musculaire et de tendons qui le rattachent aux os.
Un muscle peut avoir plusieurs origines et terminaisons sur différents os et croiser une articulation (muscle monoarticulaire) ou plusieurs (muscle biarticulaire ou polyarticulaire; @fig:mono-biarticular-muscle).

#figure(
  scaled-include(path("media/muscle-mono-bi-articulaire.typ"), width: 70%),
  caption: [Muscle monoarticulaire (soléaire) et biarticulaire (gastrocnémien) : corps musculaire, tendons et articulations croisées.],
)<fig:mono-biarticular-muscle>

Le muscle est principalement composé de cellules musculaires elles-mêmes constituées de myofibrilles.
Ces cellules sont organisées et maintenues par de nombreuses structures, de l'échelle macroscopique à l'échelle microscopique.
L'épimysium entoure le muscle; on trouve ensuite des paquets de fibres (fascicules ou faisceaux musculaires) qui sont maintenus ensemble par un autre tissu conjonctif appelé périmysium.
Les fibres musculaires sont entourées individuellement d'un endomysium.
Au niveau de la myofibrille, les myofilaments d'actine et de myosine sont organisés en sarcomères.
C'est le glissement des myofilaments les uns sur les autres qui permet le raccourcissement du muscle dans sa globalité (@fig:sarcomere-actin-myosin-sliding).
Les éléments de base ne changent pas de taille: ils se chevauchent plus ou moins.
Les myofilaments épais sont appelés myosine.
Ils sont entourés de plusieurs filaments fins d'actine.
Les têtes des filaments de myosine forment un pont avec l'actine lors de la contraction musculaire en présence d'énergie et d'un message d'activation.
Plus le nombre de ponts actomyosine sera important, plus la force générée sera grande.
#figure(
  scaled-include(path("media/sarcomere-actine-myosine.typ"), width: 90%),
  caption: [
    Sarcomère relâché et contracté : les filaments d'actine glissent le long des filaments de myosine grâce aux ponts actomyosine.
    Les filaments ne changent pas de longueur, seul leur chevauchement augmente.
  ],
)<fig:sarcomere-actin-myosin-sliding>

== Modèles musculaires
=== Évolution des modèles
Avec les années, les modèles musculaires se sont améliorés pour devenir de plus en plus physiologiques (@fig:muscle-model-evolution).
Le premier modèle ($["A"]$ Weber, 1846) réduit le muscle à un simple ressort.
Ce ressort sera ensuite amorti pour tenir compte des pertes d'énergie lors des mouvements ($["B"]$ Hill, 1922).
Quelques années plus tard, un nouvel élément élastique, qui correspond aux propriétés élastiques du tendon, est ajouté en série avec le ressort amorti ($["C"]$ Levin et Wyman, 1927).
En 1938, Hill $["D"]$ introduit un élément important de la contraction musculaire: l'élément contractile.
Ce dernier peut créer de la force sans être préalablement étiré.
D'expérience en expérience sur la fibre isolée, Hill propose un nouveau modèle composé d'un élément contractile en série avec un élément élastique et, en parallèle de ceux-ci, d'un autre élément élastique ($["E"]$ Hill, 1950).
Dans ce modèle à trois composantes, la composante contractile représente la production de force par les ponts actomyosine.
La composante élastique série représente l'élasticité placée en série avec la composante contractile : le tendon et l'aponévrose (partie passive), ainsi que l'élasticité propre des ponts actomyosine (partie active).
La composante élastique parallèle représente les tissus qui s'étirent en même temps que les fibres : les tissus conjonctifs qui les entourent (épimysium, périmysium et endomysium) et des protéines élastiques comme la titine.
On commence progressivement à dissocier les composants du muscle (tendons, fascia, myofilaments, etc.).


#figure(
  scaled-include(path("media/modeles-musculaires.typ"), width: 80%),
  caption: [Exemples de modèles musculaires.],
)<fig:muscle-model-evolution>

=== Relation force-longueur
Le muscle produit une force maximale en fonction de son état, c'est-à-dire de son étirement (longueur par rapport à la longueur optimale $L_0$) et de sa vitesse de raccourcissement.
On parle alors des relations force-longueur ($f_l$) et force-vitesse ($f_v$).

La relation force-longueur, qui a grossièrement la forme d'un U inversé, s'explique par le nombre de ponts actomyosine au moment de la contraction (@fig:sarcomere-active-force-length).
Si le muscle est trop étiré, peu de têtes de myosine peuvent être en contact avec les filaments d'actine.
Lorsque le muscle se rapproche de la longueur optimale --- longueur pour laquelle le muscle produit le plus de force --- alors le nombre de ponts augmente et la force générée devient plus importante.
Lorsque le muscle se raccourcit de plus en plus, la force musculaire décroit à nouveau, car le recouvrement des myofilaments devient trop important.
Cette relation force-longueur explique pourquoi on est plus faible dans certaines positions.

#figure(
  scaled-include(path("media/relation-force-longueur.typ"), width: 100%),
  caption: [
    Relation force-longueur active d'un sarcomère.
    La force dépend du nombre de ponts actomyosine possibles : elle augmente jusqu'à la longueur optimale, y reste maximale, puis diminue lorsque le sarcomère est étiré.
  ],
)<fig:sarcomere-active-force-length>

#interesting-note[
  Prenons l'exemple simple des fléchisseurs plantaires lors d'une flexion plantaire réalisée alors que la tête des métatarsiens est largement surélevée par rapport au talon.
  Les muscles seront plus forts au milieu du mouvement qu'au début, lorsqu'ils sont très étirés, ou qu'à la fin du mouvement, près de la flexion maximale.
]

À cette composante active de la force, produite par les fibres musculaires, s'ajoute une composante passive qui provient de l'étirement des tissus conjonctifs entourant les fibres (épimysium, périmysium et endomysium) et de certaines protéines élastiques des myofilaments comme la titine.
Cette relation est de forme exponentielle: lorsque le muscle est raccourci, la force due à la raideur des tissus conjonctifs est quasi nulle.
Avec l'allongement du muscle et, par conséquent, des tissus non contractiles, la résistance augmente (@fig:muscle-force-length-active-passive).


#figure(
  scaled-include(path("media/force-longueur-actif-passif.typ"), width: 100%),
  caption: [Relations force-longueur.],
)<fig:muscle-force-length-active-passive>

On connait cette sensation, par exemple lors des étirements passifs des ischiojambiers.
Nous disposons d'une grande amplitude de mouvement avant d'arriver à une sensation de "tiraillement" due à l'étirement des tissus conjonctifs; il ne reste alors que quelques degrés de flexion de la cuisse par rapport au bassin avant d'atteindre l'amplitude maximale et de sentir une très forte tension dans le muscle.
L'amplitude articulaire n'est pas toujours limitée par les tissus conjonctifs des muscles (#eg, flexion de la hanche, flexion plantaire, extension de l'épaule) mais peut aussi provenir d'un contact os--os (#eg, extension du coude) ou de structures tendineuses ou ligamentaires (#eg, abduction/adduction du genou).

Lorsqu'on s'intéresse au muscle non plus isolé, mais dans une condition anatomique réelle où il a pour objectif de mettre en rotation les segments corporels, la compréhension devient plus complexe, car il faut prendre en compte les insertions des muscles pour déterminer leurs leviers, qui peuvent être plus ou moins avantageux.
Prenons l'exemple des tractions ou _chin-up_: la phase la plus difficile est de passer des coudes tendus à une légère flexion.
Ce phénomène est dû principalement au très faible bras de levier des fléchisseurs du coude (#ie, biceps brachial et brachial) pour mettre en rotation l'avant-bras (@fig:chin-up-biceps-lever-arm).
Une force très importante doit être générée pour créer un moment suffisant.
C'est pourquoi les sportifs n'étendent pas totalement les coudes entre les répétitions.

#figure(
  scaled-include(path("media/traction-bras-levier.typ"), width: 90%),
  caption: [Bras de levier du biceps brachial lors d'une traction : très faible coudes tendus, plus grand coudes fléchis.],
)<fig:chin-up-biceps-lever-arm>

Pour déterminer la relation force-longueur d'un muscle isolé, on procède en plusieurs étapes qui peuvent se résumer de la façon suivante: le muscle est attaché d'un côté à une partie fixe munie d'un capteur de force.
L'autre extrémité est attachée à une partie mobile qui permet de modifier sa longueur.
Le muscle est progressivement étiré de manière passive, et une force est obtenue à chaque position.
On peut alors déterminer la composante passive de la relation force-longueur.
Ensuite, on répète l'opération en excitant le muscle par une stimulation électrique.
On obtient alors la somme de la composante active et de la composante passive précédemment mesurée.
Il est enfin possible, par soustraction, d'obtenir la force produite par les éléments contractiles du muscle.

=== Relation force-vitesse
En ce qui concerne la relation force-vitesse, le muscle n'est pas non plus capable de produire une force égale quelle que soit sa vitesse de raccourcissement (pour une contraction concentrique) ou d'allongement (lors d'une contraction excentrique).

La relation force-vitesse dépend du sens de la vitesse : en contraction concentrique (vitesse positive), elle suit une hyperbole (relation de Hill); en contraction excentrique (vitesse négative), la force augmente au-delà de la force isométrique puis plafonne (@fig:muscle-force-velocity).


#figure(
  scaled-include(path("media/relation-force-vitesse.typ"), width: 70%),
  caption: [Relations force-vitesse.],
)<fig:muscle-force-velocity>

La référence est la force maximale isométrique.
Lorsque le muscle produit de la force en se raccourcissant, la force maximale diminue progressivement jusqu'à tendre vers $0$.
À la vitesse maximale de contraction, le muscle ne produit pratiquement plus de force.
En excentrique, la force maximale est plus importante que la force isométrique; elle peut atteindre $1.5$ fois la force maximale isométrique.
On sait par expérience que l'on produit plus de force en retenant une charge qu'en cherchant à la déplacer (#eg, développé-couché ou squat).
Avec la vitesse d'étirement du muscle, la force maximale augmente progressivement pour tendre vers une valeur maximale.
