#figure(
  kind: table,
  caption: [User stories for activity E, Learn about the art (steps: read a curated article, listen to it, read about the artist).],
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, 2fr, auto, auto, 2fr),
      align: (left + top, left + top, center + top, center + top, left + top),
      inset: 5pt,
      stroke: 0.5pt + gray,
      fill: (_, y) => if y == 0 { luma(230) },
      table.header([*ID*], [*User story*], [*Persona*], [*Release*], [*Acceptance criterion*]),

      [US-20],
      [As a parent without an art background, I want to read a curated article linked from the event page, written for non-specialists, so that I can explain the exhibition to my kids.],
      [P1], [MVP],
      [Given an event with a published curated article, when I open "About this exhibition" on the event page, then the article opens with its title and author.],

      [US-21],
      [As a visitor with poor eyesight, I want to listen to a curated article read aloud, with play, pause and progress, so that I don't have to read small text (HE-12).],
      [P3], [MVP],
      [Given a curated article, when I tap "Listen to article", then audio starts and I can pause it and see how far it has played.],

      [US-22],
      [As a visitor with poor eyesight, I want to increase the text size, so that I can read every screen comfortably (HE-16).],
      [P3], [Release 2],
      [Given any screen, when I choose a larger text size in settings, then all text on all screens is shown larger.],

      [US-23],
      [As a visitor who remembers an artist from her youth, I want to read a short biography of the artist in the article, so that I can relate the works to the artist's life.],
      [P3], [Release 2],
      [Given an article about an exhibition, when I open it, then a section about the artist appears with name, dates and a short biography.],
    )
  },
) <tab:us-e>
