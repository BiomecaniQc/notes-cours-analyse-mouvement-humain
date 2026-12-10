#import "../../common/lib.typ": *


= Marche et démarche
#learning-objectives((
  "Comprendre l'importance de la locomotion pour l'autonomie des personnes",
  "Connaitre les grandes caractéristiques du pas de marche",
  "Comprendre comment la marche évolue avec l'âge",
))

== Introduction
Cette motricité si banale fait l'objet, partout dans le monde et depuis de nombreuses années, d'une part très importante des publications scientifiques et des analyses cliniques.
Notre environnement est bâti en considérant la marche comme un prérequis pour se mouvoir.
Notre environnement standardisé laisse peu de place aux personnes à mobilité réduite.
Un des objectifs des cliniques de marche, qui regroupent des biomécaniciens, des physiothérapeutes, des orthopédistes et bien d'autres professionnels du secteur de la santé, voire de la robotique humanoïde, est de redonner de l'autonomie aux personnes par la posture debout et la marche.
Le handicap des personnes à mobilité réduite provient de notre environnement: les lieux publics sont parfois accessibles, mais les équipements ne sont pas à la bonne hauteur ou les espaces ne sont pas suffisamment grands, etc.
Moins la locomotion sera assistée ou éloignée de la marche, plus la personne augmentera son autonomie et, par conséquent, diminuera son handicap.
L'accidenté de la route, avec l'aide du corps médical, mettra tout en œuvre pour retrouver la marche, en passant par des étapes de locomotion avec déambulateur pour répartir les forces de contact avec le sol entre les membres supérieurs et inférieurs.
Il en est de même pour les personnes âgées qui se meuvent à l'aide de cannes ou d'un déambulateur avant d'être parfois contraintes de se déplacer en fauteuil roulant, voire de ne plus se déplacer du tout.
Dans ce cas, le handicap devient lourd, avec une perte des contacts humains et une forte diminution de la dépense énergétique, puisque la locomotion sollicite d'importantes masses musculaires des membres inférieurs.

#interesting-note[
  *Le saviez-vous?*

  On nomme handicap la limitation des possibilités d'interaction d'un individu causée par une déficience qui provoque une incapacité, permanente ou présumée définitive, et qui elle-même mène à un handicap moral, intellectuel, social ou (et) physique.
]

La marche est à la fois naturelle et un défi.
En robotique humanoïde, outre la symbolique divine de créer des machines aussi proches que possible de l'humain, une des motivations est la conception d'exosquelettes ou orthèses motorisés pour apporter davantage d'autonomie.
Les robots bipèdes sont encore loin des performances humaines tant en termes d'autonomie que d'endurance ou de vitesse.
La course des meilleurs robots, si extraordinaire qu'elle soit pour le roboticien, fait encore rire le moindre athlète.
Les genoux ne sont pas en extension complète et la démarche reste quasi statique afin d'assurer un certain équilibre à tout instant en cas d'imprévu.
S'il nous est possible de marcher, tourner la tête, récupérer un objet lourd puis monter sur le trottoir, etc. (#ie, faire une succession de tâches simples lors de la locomotion), ces mouvements ont demandé de nombreuses heures d'apprentissage et nécessitent toujours de fortes anticipations.

La phase d'apprentissage de la marche est longue et l'évolution du patron de marche se poursuit tout au long de la croissance.
La démarche va évoluer par la suite lors d'une prise de poids (#eg, grossesse, port d'un sac à dos ou obésité), puis avec la perte des capacités physiques, la baisse de l'acuité visuelle ou d'autres pathologies qui peuvent augmenter le risque de chute en altérant le contrôle de la motricité.
Le bébé ne nait pas avec la capacité de marcher.
Il faut pouvoir coordonner l'ensemble des muscles des membres inférieurs et, dans une moindre mesure, ceux du reste du corps, ainsi que mettre en place des stratégies d'évitement de chute.
La variété des situations motrices de marche (#eg, changement de direction, de hauteur, évitement d'obstacle, changement de vitesse) et des tâches associées à la locomotion (#eg, prises d'informations visuelles, déplacement d'objet, pointage) va permettre de créer des anticipations motrices et de définir une gamme des possibles.

Enfin, la marche est une expression sociale, une signature motrice.
En voyant quelqu'un marcher de dos ou au loin, il est possible de le reconnaitre avec une forte probabilité.
Il n'est pas toujours possible d'expliquer les caractéristiques propres à la démarche d'une personne, mais cet ensemble de paramètres peut être très personnel.
De même, il est possible d'avoir une idée de l'état de fatigue, de l'humeur, etc. de la personne en observant sa démarche.

La marche est une motricité complexe et stylisée qu'il faut apprendre, parfois réapprendre ou adapter, et qu'il est important d'acquérir puis de conserver, car elle va de pair avec l'exploration de l'environnement chez l'enfant et avec l'autonomie chez l'adulte.

== Paramètres spatio-temporels de la marche
La marche est une progression du corps vers l'avant.
Par des mouvements combinés de rotation, les articulations permettent cette translation vers l'avant, faite de pas alternés.
Un cycle de marche se compose de deux pas successifs, le pas droit et le pas gauche par exemple.
Chaque jambe a alors un rôle de support puis d'oscillation.
À la différence de la course, la marche se caractérise par une période de double appui: le pied droit et le pied gauche sont en contact avec le sol pendant une courte période avant qu'une jambe ne commence son oscillation.
La phase de support dure en moyenne $60%$ du temps ($20%$ pour le double appui et $40%$ pour le simple appui) contre $40%$ pour la phase d'oscillation.
Les membres inférieurs ont donc comme rôle de supporter le corps et de le propulser vers l'avant.
Le cycle de marche se divise ainsi en deux phases, elles-mêmes découpées en périodes, chacune débutant par un évènement précis (@tab:gait-phases).

#figure(
  caption: [Phases et périodes du cycle de marche (en pourcentage du cycle, pour une jambe).],
  table(
    columns: 4,
    align: (left, left, center, left),
    inset: 6pt,
    fill: (x, y) => if y == 0 { table-header-color },
    [*Phase*], [*Période*], [*% du cycle*], [*Évènement initial*],
    table.cell(rowspan: 3)[Support],
    [Réception],
    [$0$ à $15$],
    [Contact initial],
    [Appui intermédiaire], [$15$ à $40$], [Flexion du genou],
    [Poussée], [$40$ à $60$], [Le talon quitte le sol],
    table.cell(rowspan: 2)[Oscillation],
    [Envol],
    [$60$ à $80$],
    [Le pied quitte le sol],
    [Atteinte], [$80$ à $100$], [Le pied passe devant l'autre jambe],
  ),
)<tab:gait-phases>

À chacune des périodes correspond un comportement normal, et selon l'écart à cette norme, il est possible de diagnostiquer des comportements pathologiques.
La détection de ces évènements se fait à partir des mesures des forces, de la cinématique ou simplement visuellement.

À partir de la cinématique de la marche, de nombreux paramètres spatio-temporels sont calculés.
La cadence, tout d'abord, se définit comme le nombre de pas par minute.
Il est possible de mesurer la longueur de chaque pas et ainsi de calculer la vitesse de déplacement comme étant le produit de la cadence par la longueur de pas, le tout divisé par $60$ pour avoir une vitesse en #unit[m/s].
La largeur du pas est aussi un indice de maturité et de stabilité.
D'autres paramètres tels que le pourcentage des périodes de double et de simple appui ou la hauteur de franchissement (#ie, la distance entre le sol et l'orteil) sont couramment analysés.
Ces paramètres varient avec la morphologie des individus et avec la croissance.
À partir de données normatives, il est possible d'estimer le degré de développement d'un enfant par exemple.

== Évolution de la marche avec la croissance
La longueur des pas augmente tout au long de la croissance; elle passe de $15-#qty[20][cm]$ pour un bébé qui commence à marcher à plus de #qty[60][cm] à l'âge adulte.
Cette augmentation s'explique principalement par la longueur des membres inférieurs.
La cadence, quant à elle, diminue, notamment entre la première et la troisième année, pour passer de #qty[180][pas/min] à $150$.
À l'âge adulte, elle se stabilisera vers $110-#qty[120][pas / min]$.
Il en résulte que la vitesse de marche augmente presque linéairement avec l'âge pendant la croissance, pour doubler entre l'enfance et l'âge adulte ($0.6$ à #qty[1.2][m / s]).
Comparativement à l'adulte et compte tenu de ses dimensions, l'enfant ne marche pas lentement.
Il compense sa faible longueur de pas par une cadence élevée afin de pouvoir "suivre" l'adulte.

Le pourcentage de temps passé en simple appui augmente avec la croissance et la maturité de la marche.
L'enfant reste environ $32%$ de son temps en simple appui alors que l'adulte approche les $40%$.
La stratégie de l'enfant de passer plus de temps en double appui est liée à la stabilité, tout comme sa largeur de pas.
En effet, si l'on exprime le rapport entre la largeur du bassin et l'écartement des talons, on remarque que l'enfant diminue sa largeur de pas durant les premières années.
Au début, ses pas sont aussi larges que son bassin; avec les années, ils se resserrent pour devenir de deux à deux fois et demie moins larges que le bassin.
Le rapprochement des pieds vers l'axe médian traduit une meilleure maitrise de l'équilibre.

== Dynamique de la marche
Afin de tenir compte des différences de morphologie, les forces sont le plus souvent exprimées en newtons par kilogramme $[#unit[N / kg]]$.
La force est en fait divisée par la masse corporelle de chaque individu afin de pouvoir comparer les individus entre eux.
Le profil de force antéropostérieure lors d'une marche à vitesse constante est représenté à la @fig:gait-curves A.
On observe tout d'abord une aire négative qui correspond à une phase de ralentissement depuis le contact initial jusqu'au milieu de la phase de support (pendant l'appui intermédiaire).
La seconde aire, positive, correspond à la propulsion, de la fin de l'appui intermédiaire jusqu'à la poussée; le sujet récupère la vitesse perdue.
Comme la variation de vitesse est globalement nulle lors d'un cycle, la somme des impulsions est égale à zéro.

#figure(
  caption: [
    Au cours d'un cycle de marche (d'un contact initial au suivant) : force de réaction antéropostérieure (A), force de réaction verticale (B) et angle de flexion du genou (C).
    Les forces ne s'exercent que pendant la phase de support.
    Courbes typiques d'un adulte, exprimées par kilogramme de masse corporelle.
  ],
  scaled-include(path("media/cycle-marche-courbes.typ"), width: 85%),
)<fig:gait-curves>

La force verticale décrit quant à elle deux pics consécutifs (@fig:gait-curves B).
Le premier pic correspond à la réception: après le contact initial, le poids du corps est transféré sur la jambe d'appui et le centre de masse, qui descendait, est freiné puis renvoyé vers le haut.
Le second pic correspond à la poussée: les fléchisseurs plantaires de la cheville propulsent le corps vers le haut et vers l'avant avant que le pied ne quitte le sol.
Entre les deux, la force descend sous le poids alors que le centre de masse passe au-dessus du pied d'appui et commence à redescendre.

On remarque que l'angle du genou varie tout au long du cycle de marche (@fig:gait-curves C).
Alors que le genou est tendu lors du contact initial, on remarque une première flexion pendant la réception, suivie d'une extension pendant l'appui intermédiaire; la flexion reprend dès la poussée.
Par la suite, une flexion importante se produit lors de l'oscillation pour que le pied puisse éviter le sol tout en conservant le bassin horizontal.

En analysant les moments articulaires, on peut comprendre plus en profondeur les mécanismes de la marche.
Par exemple, la cheville, qui effectue également des mouvements de flexion et d'extension lors du cycle de marche, a une activité musculaire quasi exclusivement de flexion plantaire.
Comme cette action de flexion plantaire se produit à la fois lors des mouvements de flexion dorsale et plantaire, on peut déterminer si l'activité musculaire est concentrique ou excentrique.

Quand la vitesse de marche augmente, la période de double appui se réduit de plus en plus jusqu'à devenir inexistante.
À cet instant, on court.
La course se caractérise par une succession de simples appuis ($70-80%$ du temps d'un cycle) et de phases aériennes ($20-30%$).#todo[Proposition à vérifier : la transition marche-course est brusque (vers #qty[2][m/s]) plutôt que progressive; les pourcentages $70-80%$ / $20-30%$ valent pour une course lente, alors qu'en sprint l'appui descend sous $50%$ du cycle (ils dépendent donc de la vitesse).]
Le simple appui se divise en une période de réception suivie d'une période de poussée; vient ensuite la phase d'oscillation.
