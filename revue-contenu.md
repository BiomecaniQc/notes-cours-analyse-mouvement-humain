# Revue de contenu — points relevés lors de la passe de français (2026-12-03)

Ces points n'ont **pas** été corrigés : ils touchent le fond (physique, chiffres, réponses) et demandent une décision de l'auteur.
Numéros de ligne approximatifs (après la passe de français).

## Reprise du travail (note pour Claude sur un autre ordinateur)

État au 2026-12-03 : on traite un à un les `#todo` de `main.typ`. Déjà faits : vidéos (`common/video-figure.typ`, paramètre `url:` → code QR), flèches `$arrow(x)_i$`, harmonisation des couleurs, palette adaptée au daltonisme (`common/palette.typ`), passe de français complète (EPS230 et KIN2101 compilent). Les éléments `#todo` correspondants dans `main.typ` n'ont pas encore été retirés : demander à l'auteur.

**Prochaines étapes (attendre l'accord de l'auteur avant chaque modification) :**

1. **Décisions de forme en suspens** (section « Propositions de forme non appliquées » plus bas) : titre « Notes de cours », date en minuscules avec « 1er », « Liste des figures/tableaux/vidéos », graphies soudées (préappel, interappui, cocontraction, proximodistal, ischiojambiers), `#eg` → `#ie`.
2. **Interprétations à confirmer** (dernière section) : 4 phrases réécrites par interprétation ; faire valider ou rétablir le sens voulu.
3. **Erreurs [E]** : proposer de les corriger. L'auteur en a déjà corrigé certaines (sous-puces « Correction : » ; vérifier `cinetique-translation/main.typ:168` comme demandé). Les réponses d'exercices et la physique [S] demandent son jugement : proposer, ne pas trancher seul.
4. **Palette** : l'auteur n'a pas encore confirmé la palette « daltonisme » (rouge `#7f1d1d`, vert `#66bb6a`, or `#d4a017`, bleu `#2f3fa0`, « purple » = magenta `#ad1457`, orange `#d84315`). L'ancienne : rouge `#c62828`, vert `#2e7d32`, or `#c49000`, violet `#7b1fa2`, orange `#e65100`. Paires encore faibles en deutéranopie : or/orange, rouge/magenta.
5. Offres optionnelles non reprises : convertir les autres vidéos au paramètre `url:` ; arcs de rotation or → gris (fig. 5.2) ; étiquette `arrow(v) = r Delta theta` dans `vitesse-angulaire-lineaire` (devrait être s).

**Conventions convenues avec l'auteur** (la mémoire de Claude ne suit pas d'un ordinateur à l'autre) :

- *Français* : orthographe rectifiée 1990, usage québécois/OQLF ; corriger les fautes et les tournures maladroites sans restructurer. Ne pas toucher aux maths, étiquettes, `@ref`, URL, `#qty`, macros ni commentaires. L'espace fine avant « : ; ? ! » est ajoutée automatiquement par le gabarit : ne pas l'écrire à la main.
- *Couleurs* : axes spatiaux x rouge, y vert, z bleu (y compris repères locaux) ; axes de graphiques de données neutres (gris). Or = résultat, somme ou grandeur clé de la figure. Catégories : bleu, puis `palette.purple`, puis `palette.orange`. Rouge/vert avec un autre sens seulement dans les figures sans axes spatiaux. Forces musculaires toujours rouges. Pivots/points d'appui `palette.dark`. Lignes de projection de la couleur de la coordonnée lue. Tracés intermédiaires sur photos en orange. Si une légende ou le texte nomme une couleur, la changer avec la figure. Surveiller le contraste entre éléments voisins.
- *Figures* : CeTZ 0.4.1, unités avec `#qty`/`#unit`, couleurs via `palette`. Brancher toute nouvelle figure dans `main.typ` tout de suite pour l'aperçu.
- *Compilation* : `typst compile main.typ --input config=configs/EPS230.toml` (idem KIN2101). Pour quelques chapitres, copier la config en `configs/_x.local.toml` en réduisant `chapters-to-include`, puis la supprimer.

La copie d'avant la passe de français était dans un dossier temporaire de l'ancien ordinateur : elle n'est pas disponible ici. (TLDR : j'ai une copie Git de l'ancienne version)

---

Légende : **[E]** erreur manifeste (formule, chiffre, coquille dans le code) · **[S]** formulation scientifiquement discutable · **[R]** donnée/record à mettre à jour · **[?]** ambiguïté

