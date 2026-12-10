#import "../../common/lib.typ": *

= Formules utiles

#show heading.where(level: 2): it => {
  align(center, [#it.body])
}
#show heading.where(level: 3): it => it.body

#v(1em)
== Feuille d'équations

#let span(cols, alignment: center, body) = grid.cell(
  colspan: cols,
  align: alignment + horizon,
  body,
)
#let rspan = span.with(alignment: right)
#let lspan = span.with(alignment: left)


#{
  show math.equation.where(block: true): set align(left)

  grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    align: (center, center),
    inset: 6pt,
    span(2)[*Translation*], span(2)[*Rotation*],

    // Cinématique
    span(4)[*Cinématique*],
    rspan(1)[Position],
    lspan(1)[$arrow(x)$],
    rspan(1)[Angle],

    lspan(1)[$arrow(theta)$],

    rspan(1)[Vitesse],
    lspan(1)[$arrow(v) = (arrow(x)_f - arrow(x)_i) / (t_f - t_i)$],

    rspan(1)[Vitesse angulaire],
    lspan(1)[$arrow(omega) = (arrow(theta)_f - arrow(theta)_i) / (t_f - t_i)$],

    rspan(1)[Accélération],
    lspan(1)[$arrow(a) = (arrow(v)_f - arrow(v)_i) / (t_f - t_i)$],

    rspan(1)[Accélération angulaire],
    lspan(1)[$arrow(alpha) = (arrow(omega)_f - arrow(omega)_i) / (t_f - t_i)$],

    rspan(2)[Vitesse tangentielle],
    lspan(1)[$v = r omega$],
    grid.cell(rowspan: 3, align: left + horizon)[où $r$ est le rayon],
    rspan(2)[Accélération tangentielle],
    lspan(1)[$a_T = r alpha$],
    rspan(2)[Accélération radiale], lspan(1)[$a_R = r omega^2$],

    // Inertie
    span(4)[*Inertie*],
    rspan(1)[Masse],
    lspan(1)[$m$],
    rspan(1)[Moment d'inertie en $O$],
    lspan(1)[$I_O = m d^2$],

    rspan(1)[Position du\ centre de masse],
    lspan(1)[$ m arrow(O G)= sum_(k=1)^n m_k arrow(O G_k) $],
    span(2)[],

    // Cinétique
    span(4)[*Cinétique*],
    rspan(1)[Quantité de\ mouvement],
    lspan(1)[$arrow(p) = m arrow(v)$],
    rspan(1)[#moment-cinetique.name],
    lspan(1)[$arrow(#moment-cinetique.symbol) = I arrow(omega)$],

    rspan(1)[Quantité de\ mouvement du corps],
    lspan(1)[$ arrow(p) = sum_k^n m_k arrow(v)_k $],
    rspan(1)[#moment-cinetique.name\ du corps],
    lspan(1)[$
      arrow(#moment-cinetique.symbol) = sum_k^n ( I_k arrow(omega)_k + arrow(O G_k) and m_k arrow(v)_k)
    $],

    // Efforts
    span(4)[*Efforts*],
    rspan(1)[Force], lspan(1)[$arrow(F)$],
    rspan(1)[Moment (en 3D)],
    lspan(1)[$ arrow(M) = arrow(O M) and arrow(F) $],
    rspan(2)[],
    rspan(1)[Moment (en 2D)],
    lspan(1)[$norm(arrow(M)) = F times d_perp$],

    // Dynamique
    span(4)[*Dynamique*],
    rspan(1)[Principe fondamental\ de la dynamique],
    lspan(1)[$ sum_k arrow(F)_k = m arrow(a) $],
    rspan(1)[Théorème #moment-cinetique.du],
    lspan(1)[$ sum_k arrow(M)_k = I arrow(alpha) $],

    rspan(1)[Impulsion],
    lspan(1)[$arrow(F) Delta t = m Delta arrow(v)$],
    span(2)[],

    // Énergie et travail
    span(4)[*Énergie et travail*],
    rspan(2)[Énergie potentielle de pesanteur],
    lspan(2)[$E_"PP" = m g h$],
    rspan(2)[Énergie cinétique de translation],
    lspan(2)[$E_"CT" = 1 / 2 m v^2$],
    rspan(2)[Énergie cinétique de rotation],
    lspan(2)[$E_"CR" = 1 / 2 I omega^2$],
    rspan(2)[Travail],
    lspan(2)[$W = Delta E$],
    rspan(2)[Travail d'une force],
    lspan(2)[
      $W = arrow(F) dot arrow(d) = norm(arrow(F)) cos(theta) times norm(arrow(d))$
    ],
    rspan(2)[Travail articulaire\ (via le travail des forces internes)],
    lspan(2)[$
      W_1 &= integral_(t_i)^(t_f) abs(dif E_"C" + dif E_"PP" - delta W_arrow(F)_"c") \
      &approx sum_(t=t_i)^(t_(f-1)) abs(Delta E_("C",t) + Delta E_("PP",t) - W_(arrow(F)_"c",t))
    $],
    rspan(
      2,
    )[Travail articulaire\ (via les puissances articulaires, borne minimale)],
    lspan(2)[$
      W_(2a) & = integral_(t_i)^(t_f) abs(sum_k P_k (t)) dif t \
             & approx sum_(t=t_i)^(t_(f-1)) abs(sum_k overline(P)_(k,t)) Delta t
    $],
    rspan(
      2,
    )[Travail articulaire\ (via les puissances articulaires, borne maximale)],
    lspan(2)[$
      W_(2b) & = integral_(t_i)^(t_f) sum_k abs(P_k (t)) dif t \
             & approx sum_(t=t_i)^(t_(f-1)) sum_k abs(overline(P)_(k,t)) Delta t
    $],
    rspan(2)[Puissance],
    lspan(2)[$ P = (W) / (Delta t) = (Delta E) / (Delta t) $],
    rspan(2)[Puissance articulaire],
    lspan(2)[$P = arrow(M) dot arrow(omega)$],

    span(4)[*Hydro- et aérodynamique*],
    rspan(2)[Résistance de trainée (aérodynamique)],
    lspan(2)[$R = 1/2 times rho times C_x times S times v^2$],
    rspan(2)[Force de portance (aérodynamique)],
    lspan(2)[$R = 1/2 times rho times C_z times S times v^2$],

    rspan(2)[Résistance visqueuse (hydrodynamique)],
    lspan(2)[$R_V & = 1/2 times rho_"eau" times C_V times S times v^2$],
    rspan(2)[Résistance de vague (hydrodynamique)],
    lspan(
      2,
    )[$R_W & = 1/2 times rho_"eau" times C_W times sigma / L times v^2$#todo[Vérifier la formule de $R_W$ : avec $C_W$ sans unité, $sigma slash L$ (en m) ne donne pas des newtons.
      Vérifier la source ou préciser l'unité de $C_W$.]],

    rspan(2)[Poussée d'Archimède],
    lspan(2)[$arrow(P)_A = - rho V arrow(g)$],
  )
}


== Table de conversion
#{
  show math.equation.where(block: false): set math.frac(style: "horizontal")

  // A physical quantity that can be converted:
  // - label: shown in the "x" / "y" columns
  // - with-unit: formats a value with its unit (used in the example)
  let quantity(label, with-unit) = (label: label, with-unit: with-unit)
  // Shortcut for a quantity named `name` with unit `u` (e.g. [km / h])
  let simple(name, u, newline: true) = quantity(
    [#name#if newline [\ ] else [ ]$[#unit(u)]$],
    v => $#v #unit(u)$,
  )

  // Angles
  let degrees = quantity([degrés $[degree]$], v => to-degree(v))
  let radians = simple([radian], [rad], newline: false)
  let turns = simple([tour], [tr], newline: false)
  // Angular velocities
  let rad-per-s = simple([radian / seconde], [rad / s])
  let rpm = simple([tour / minute], [tr / min])
  // Linear velocities
  let km-per-h = simple([kilomètre / heure], [km / h])
  let m-per-s = simple([mètre / seconde], [m / s])
  let min-per-km = simple([allure], [min / km])
  // Mass and force
  let pounds = simple([livre], [lb], newline: false)
  let kilograms = simple([kilogramme], [kg], newline: false)
  // Masse ⇒ poids : relation W = m g (sur Terre), pas une conversion d'unités
  let mass = simple([masse], [kg], newline: false)
  let weight-earth = simple([poids sur Terre], [N])
  // Energy and power
  let kcal = simple([kilocalorie], [kcal], newline: false)
  let kj = simple([kilojoule], [kJ], newline: false)
  let watts = simple([watt], [W], newline: false)
  let kcal-per-h = simple([kilocalorie / heure], [kcal / h])

  // One row of the conversion table.
  // - equation: function taking the value of x and returning the right-hand side of y = ...
  // - example: (x value, y value)
  // - approx: use ≈ instead of = for the result of the example
  let conversion(from, to, equation, example, approx: false) = {
    let (x-value, y-value) = example
    let eq = if approx { sym.approx } else { sym.eq }
    (
      from.label,
      $=>$,
      to.label,
      $y = #equation($x$)$,
      $
        #(from.with-unit)(x-value) => #(to.with-unit)(y-value) \
        y = #equation(x-value) #eq #y-value
      $,
    )
  }

  align(center, block(breakable: true, table(
    columns: (1fr, auto, 1fr, auto, auto),
    align: center + horizon,
    stroke: (x, y) => {
      (
        (top: 1pt, bottom: 1pt)
          + if x == 0 { (left: 1pt) } else if x > 1 { (right: 1pt) }
      )
    },
    table.header(repeat: true,)[$x$][$=>$][$y$][Équation][Exemple],

    // Angles
    ..conversion(turns, radians, x => $2 pi times (#x)$, (1, $2 pi$)),
    ..conversion(degrees, radians, x => $pi / 180 times (#x)$, (360, $2 pi$)),
    ..conversion(radians, degrees, x => $180 / pi times (#x)$, ($2 pi$, 360)),

    // Angular velocities
    ..conversion(
      rpm,
      rad-per-s,
      x => $(2 pi) / 60 times (#x)$,
      (90, 9.42),
      approx: true,
    ),

    // Linear velocities
    ..conversion(
      km-per-h,
      m-per-s,
      x => $1 / 3.6 times (#x)$,
      (1, $0.2overline(777)$),
    ),
    ..conversion(m-per-s, km-per-h, x => $3.6 times (#x)$, (1, 3.6)),
    ..conversion(min-per-km, km-per-h, x => $60 / (#x)$, (5, 12)),

    // Mass and force
    ..conversion(pounds, kilograms, x => $0.4536 times (#x)$, (100, 45.36)),
    ..conversion(mass, weight-earth, x => $9.81 times (#x)$, (70, 686.7)),

    // Energy and power
    ..conversion(kcal, kj, x => $4.184 times (#x)$, (100, 418.4)),
    ..conversion(
      watts,
      kcal-per-h,
      x => $3.6 / 4.184 times (#x)$,
      (100, 86.04),
      approx: true,
    ),
  )))
}

== Trigonométrie
=== Identités trigonométriques
#grid(
  columns: (50%, 1fr),
  align: horizon,
  scaled-include(
    path("../chute-libre/media/triangle-trigonometrie.typ"),
    width: 100%,
  ),
  $
    cos(theta) & = "adjacent" / "hypoténuse" = (A C)/(A B) \
    sin(theta) & = "opposé" / "hypoténuse" = (B C)/(A B) \
    tan(theta) & = sin(θ)/cos(θ) = "opposé" / "adjacent" = (B C)/(A C)
  $,
)

=== Théorème de Thalès
#grid(
  columns: (50%, 1fr),
  align: horizon,
  scaled-include(
    path("media/triangle-thales.typ"),
    width: 100%,
  ),
  $
    (A C)/(A E) = (B C)/(D E) = (A B)/(A D)
  $,
)
