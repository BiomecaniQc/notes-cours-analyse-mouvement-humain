#import "../../../common/lib.typ": *
#import "../../moment-force/media/bras-levier-brachial.typ": subject


// Levier formé par l'avant-bras : pivot au coude (A), force du biceps F_m
// insérée à 2 cm du coude, poids R = 50 N tenu dans la main à 30 cm. La force
// musculaire est verticale, comme dans le calcul de l'exercice. Même
// dessin que la figure du bras de levier du brachial (chapitre « Moment de
// force »).

#subject(
  20,
  force: $arrow(F)_m$,
  load: $arrow(R) = #qty[50][N]$,
  insertion-label: qty[0.02][m],
  resistance-label: qty[0.3][m],
  pivot-label: $A$,
  object: "ball",
  vertical-force: true,
  label-fill: white,
)
