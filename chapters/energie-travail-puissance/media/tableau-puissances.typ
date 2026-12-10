#import "../../../common/lib.typ": *


// Exercice : dépense énergétique à partir des puissances articulaires de
// l'épaule et du coude (méthodes 2a et 2b). Les colonnes de résultats sont
// calculées ici (aires par la méthode des trapèzes) et écrites en filigrane,
// comme le tableau d'impulsion du chapitre de cinétique en translation : les
// étudiants peuvent les remplir en exercice.

// Données du chapitre (valeurs par défaut du tableau)
#let chapter-shoulder = (0, 5, 10, 15, 19, 22, 21, 16, 12, 11, 25, 30, 0, -20, -32, -31, -26, -17, -7, 0)
#let chapter-elbow = (0, 25, 26, 14, 15, 19, 22, 25, 28, 7, -2, -11, -11, -4, 3, 4, 3, 2, 1, 0)

// Nombre écrit en mode mathématique (comme $12.5$), à partir de son texte
#let math-number(s) = eval(s, mode: "math")
#let fmt(x) = if x == none { [---] } else {
  math-number(str(calc.round(x, digits: 2)))
}
// Nombre avec un nombre fixe de décimales (le temps : 0.0, 0.1, …, 1.0, …)
#let fixed(x, digits) = {
  let scaled = str(int(calc.round(x * calc.pow(10, digits))))
  while scaled.len() <= digits { scaled = "0" + scaled }
  scaled.slice(0, -digits) + "." + scaled.slice(-digits)
}
#let header-inset = (x: 5pt, y: 6pt) // en-têtes plus aérés que les données
// Première ligne d'en-tête (groupes de colonnes) : un peu plus d'espace sous
// les formules des méthodes
#let group-inset = (x: 5pt, top: 6pt, bottom: 9pt)

/// Le tableau des puissances et des aires.
///
/// - answers (str): affichage des colonnes de résultats : `"faint"` (en
///   filigrane, pour le chapitre), `"hidden"` (cases vides, pour l'énoncé d'un
///   exercice) ou `"shown"` (écrites normalement, pour la réponse).
/// - p-shoulder (array): puissances de l'épaule (W), une par instant.
/// - p-elbow (array): puissances du coude (W), même nombre de valeurs.
/// - dt (float): intervalle de temps entre deux instants (s).
/// -> content
#let power-table(
  answers: "faint",
  p-shoulder: chapter-shoulder,
  p-elbow: chapter-elbow,
  dt: 0.1,
) = {
  assert(
    answers in ("faint", "hidden", "shown"),
    message: "power-table : answers doit être \"faint\", \"hidden\" ou \"shown\"",
  )
  assert(
    p-shoulder.len() == p-elbow.len(),
    message: "power-table : p-shoulder et p-elbow doivent avoir la même longueur",
  )

  // Grandeurs calculées
  let n = p-shoulder.len()
  let sum-p = range(n).map(i => p-shoulder.at(i) + p-elbow.at(i))
  let abs-sum = sum-p.map(calc.abs)
  let sum-abs = range(n).map(i => calc.abs(p-shoulder.at(i)) + calc.abs(p-elbow.at(i)))
  // Aire (trapèze) entre l'instant courant et l'instant suivant
  let area(values, i) = if i == n - 1 { none } else { (values.at(i) + values.at(i + 1)) / 2 * dt }
  let total(values) = range(0, n - 1).map(i => area(values, i)).sum()

  // Réponse en filigrane (même gris que dans le chapitre de cinétique), vide
  // ou écrite normalement
  let answer(x) = if answers == "hidden" { [] } else if answers == "faint" {
    text(fill: palette.neutral.line.lighten(50%), fmt(x))
  } else { fmt(x) }

  set text(size: 9.5pt)
  set par(justify: false) // pas d'espaces étirés dans les en-têtes
  // Fond : couleur d'en-tête pour la première ligne, blanc pour les données
  // (le tableau peut être posé sur un fond coloré), rien pour la ligne des
  // totaux, sauf les cases de réponse
  let last = n + 2 // indice de la ligne des totaux (2 lignes d'en-tête)
  table(
    fill: (x, y) => if y == 0 { table-header-color } else if y == last { none } else { white },
    // Plus de place pour les colonnes dont l'en-tête est une formule
    columns: (0.9fr, 1fr, 1fr, 1.3fr, 1fr, 1fr, 1fr, 1fr),
    align: (col, row) => if row <= 1 { center + horizon } else {
      right + horizon
    },
    inset: (x: 5pt, y: 3.5pt),
    table.header(
      // Regroupement des colonnes : données, puis les deux méthodes (comme
      // dans la figure du calcul du travail)
      table.cell(colspan: 3, inset: group-inset)[Données],
      // La grandeur additionnée est définie dans le titre de la méthode
      table.cell(colspan: 3, inset: group-inset)[Méthode 2a \ $a_k = abs(P_e + P_c)$],
      table.cell(colspan: 2, inset: group-inset)[Méthode 2b \ $b_k = abs(P_e) + abs(P_c)$],
      // Grandeur sur la première ligne, unité sur la seconde (même style que
      // la première ligne d'en-tête, qui seule est stylée par le gabarit)
      ..(
        [Temps \ [#unit[s]]],
        [$P_"épaule"$ \ [#unit[W]]],
        [$P_"coude"$ \ [#unit[W]]],
        [$P_e + P_c$ \ [#unit[W]]],
        [$a_k$ \ [#unit[W]]],
        // Aire d'un trapèze : formule donnée dans le texte, au-dessus du tableau
        [Aire \ [#unit[J]]],
        [$b_k$ \ [#unit[W]]],
        [Aire \ [#unit[J]]],
      ).map(body => table.cell(fill: table-header-color, inset: header-inset, strong(body))),
    ),
    ..range(n)
      .map(i => (
        math-number(fixed(i * dt, 1)),
        math-number(str(p-shoulder.at(i))),
        math-number(str(p-elbow.at(i))),
        answer(sum-p.at(i)),
        answer(abs-sum.at(i)),
        answer(area(abs-sum, i)),
        answer(sum-abs.at(i)),
        answer(area(sum-abs, i)),
      ))
      .flatten(),
    table.cell(colspan: 4, stroke: none)[],
    // Étiquettes des totaux sans bordure ; seules les cases de réponse sont encadrées
    table.cell(stroke: none)[$bold(W_(2a)) =$],
    table.cell(fill: white, answer(total(abs-sum))),
    table.cell(stroke: none)[$bold(W_(2b)) =$],
    table.cell(fill: white, answer(total(sum-abs))),
  )
}

// Dans le chapitre : résultats en filigrane
#power-table()
