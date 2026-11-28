#figure(
  kind: table,
  caption: [User stories for activity D, Visit the venue (steps: get the event guide, look up a piece). The visit happens offline, so the MVP covers it through the event page (US-09 to US-11).],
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

      [US-18],
      [As a visitor, I want to download the event guide with its format and size stated, so that I can read it at the venue (HE-10).],
      [P3], [Release 2],
      [Given an event with a guide, when I tap "Download guide (PDF, size)", then the file downloads and a confirmation with an "Open" button appears.],

      [US-19],
      [As a visitor in the gallery, I want to look up a piece by its title or number, so that I get the context the wall label lacks.],
      [P2], [Later],
      [Given an exhibition with listed pieces, when I enter a piece's number, then I see its title, artist and a short description.],
    )
  },
) <tab:us-d>
