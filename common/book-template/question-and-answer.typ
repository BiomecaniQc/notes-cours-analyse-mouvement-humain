// Questions and answers
//
// Each question (multiple-choice, true-or-false, written-question) is automatically
// numbered and its answer is recorded in the current question section.
// `set-question-section(name)` starts (or resumes) a named section: numbering restarts at
// 1 for a new section. `answers(name)` lists, as a numbered list, all the answers of a
// section, and can be placed anywhere in the document (even far after the questions).
//
// Usage:
//   #set-question-section("frottements")
//   #multiple-choice([Question?], (
//     MultipleChoiceAnswer([Right], is-right: true),
//     MultipleChoiceAnswer([Wrong]),
//   ))
//   #true-or-false([Affirmation.], true)
//   #written-question([Question?], [Answer.])
//
// Side content (an image, a figure, …) is shown on the right of the question, in a column
// whose width is set by `side-width` (35% of the text width by default). The side content
// should size itself relatively to that column, e.g. `image(..., width: 100%)`.
//
//   Réponses:
//   #answers()               // answers of the current section, asked so far
//   #answers("frottements")  // all answers of the "frottements" section

#let _default-section = "default"

/// current: name of the current section
/// sections: dictionary of section name -> array of answers
#let _qa-state = state(
  "question-and-answer",
  (current: _default-section, sections: (:)),
)

/// Sets the section in which the following questions are recorded. Numbering restarts
/// at 1 for a new section, and continues where it was for an existing one.
///
/// - name (str, none): The name of the section (none resets to the default section).
/// -> content
#let set-question-section(name) = {
  let name = if name == none { _default-section } else { name }
  _qa-state.update(s => (..s, current: name))
}

#let _choice-letter(n) = numbering("(a)", n)

#let _true-false-text(value) = context {
  if text.lang == "fr" {
    if value { "Vrai" } else { "Faux" }
  } else {
    if value { "True" } else { "False" }
  }
}

/// Registers the answer and lays out a numbered question.
///
/// - body (content): The question itself (text and choices, if any).
/// - side-content (content): A supporting content on the right of the text
/// - side-width (relative): The width of the column holding the side content.
/// - answer (content): What `answers()` will show for this question.
/// -> content
#let _question(
  body,
  side-content,
  side-width,
  answer,
  extra-content-to-answer,
) = {
  _qa-state.update(s => {
    let sections = s.sections
    sections.insert(s.current, (
      ..sections.at(s.current, default: ()),
      [#answer#if extra-content-to-answer != none {
          block(inset: (
            left: 0pt,
            bottom: 4pt,
            top: -4pt,
          ))[_Précisions supplémentaires: #(extra-content-to-answer)_]
        }],
    ))
    (..s, sections: sections)
  })
  context {
    let s = _qa-state.get()
    let number = s.sections.at(s.current).len()
    let has-side = side-content != none
    block(breakable: false, inset: (bottom: 12pt), grid(
      // The side column has a defined width so that the side content can be sized
      // relatively to it (a relative width in an `auto` column has no base to refer to)
      columns: (auto, 1fr, if has-side { side-width } else { 0pt }),
      column-gutter: (0.5em, if has-side { 1.2em } else { 0pt }),
      align: (auto, auto, center),
      numbering("1.", number), body, align(center, side-content),
    ))
  }
}

/// Defines one choice of a multiple-choice question
///
/// - body (content): The text of the choice.
/// - is-right (bool): Whether this choice is a right answer.
/// -> dictionary
#let MultipleChoiceAnswer(body, is-right: false) = (
  body: body,
  is-right: is-right,
)

/// Defines a multiple-choice question. Any number of choices can be right.
///
/// - body (content): The text of the question.
/// - choices (array): The choices to be presented in the form of an array of MultipleChoiceAnswer.
/// - side-content (content): A supporting content on the right of the text
/// - side-width (relative): The width of the column holding the side content (a fraction
///   of the text width). The side content should size itself relatively to it.
/// - extra-content-to-answer (content): A supporting content put after the answers in parentheses
/// - answer-in-bold (bool): Whether to visually show the right answers in the question.
/// -> content
#let multiple-choice(
  body,
  choices,
  side-content: none,
  side-width: 35%,
  extra-content-to-answer: none,
  answer-in-bold: false,
) = {
  let is-shown(choice) = answer-in-bold and choice.is-right
  // The letter of a right answer is also bold
  let label(n) = {
    let letter = _choice-letter(n)
    if is-shown(choices.at(n - 1)) { strong(letter) } else { letter }
  }

  let right-answers = choices
    .enumerate()
    .filter(((_, choice)) => choice.is-right)
    .map(((i, choice)) => [#_choice-letter(i + 1) #choice.body])
    .join([\ ])

  _question(
    {
      body
      set enum(numbering: label, spacing: 10pt, indent: 1em)
      enum(
        ..choices.map(choice => if is-shown(choice) {
          strong(choice.body)
        } else { choice.body }),
      )
    },
    side-content,
    side-width,
    right-answers,
    extra-content-to-answer,
  )
}

/// Defines a true or false question.
///
/// - body (content): The affirmation to evaluate.
/// - answer (bool): Whether the affirmation is true.
/// - side-content (content): A supporting content on the right of the text
/// - side-width (relative): The width of the column holding the side content (a fraction
///   of the text width). The side content should size itself relatively to it.
/// - extra-content-to-answer (content): A supporting content put after the answers in parentheses
/// - answer-in-bold (bool): Whether to visually show the answer in the question.
/// -> content
#let true-or-false(
  body,
  answer,
  side-content: none,
  side-width: 35%,
  extra-content-to-answer: none,
  answer-in-bold: false,
) = {
  assert(type(answer) == bool, message: "true-or-false: answer must be a bool")
  let option(value) = {
    let txt = _true-false-text(value)
    if answer-in-bold and value == answer { strong(txt) } else { txt }
  }
  _question(
    [#body \ #h(1em) #option(true) #h(2em) #option(false)],
    side-content,
    side-width,
    _true-false-text(answer),
    extra-content-to-answer,
  )
}

/// Defines a question with a written answer.
///
/// - body (content): The text of the question.
/// - answer (content): The expected answer.
/// - side-content (content): A supporting content on the right of the text
/// - side-width (relative): The width of the column holding the side content (a fraction
///   of the text width). The side content should size itself relatively to it.
/// - space (length, none): Blank space left below the question to write the answer.
/// - extra-content-to-answer (content): A supporting content put after the answers in parentheses
/// - show-answer (bool): Whether to show the answer under the question.
/// -> content
#let written-question(
  body,
  answer,
  side-content: none,
  side-width: 35%,
  space: none,
  extra-content-to-answer: none,
  show-answer: false,
) = {
  _question(
    {
      body
      if show-answer {
        block(emph(answer))
      } else if space != none {
        v(space)
      }
    },
    side-content,
    side-width,
    answer,
    extra-content-to-answer,
  )
}

/// Lists, as a numbered list, the answers of a question section.
///
/// - name (auto, str): The section to show. With auto, shows the answers of the current
///   section asked up to this point. With a name, shows all the answers of that section,
///   wherever they are asked in the document.
/// - spacing (auto): The spacing between answers
/// -> content
#let answers(..args, spacing: auto) = context {
  show math.equation.where(block: true): set align(left)

  assert(
    args.named().len() == 0 and args.pos().len() <= 1,
    message: "answers: expects at most one section name",
  )
  let name = args.pos().at(0, default: auto)
  let all = if name == auto {
    let s = _qa-state.get()
    s.sections.at(s.current, default: ())
  } else {
    let sections = _qa-state.final().sections
    assert(
      name in sections,
      message: "answers: no question in section \"" + name + "\"",
    )
    sections.at(name)
  }
  enum(..all, spacing: spacing)
}
