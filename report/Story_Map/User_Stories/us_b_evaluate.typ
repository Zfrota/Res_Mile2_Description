
#figure(
  kind: table,
  caption: [User stories for activity B, Evaluate an event (steps: read practical information, check prices, check accessibility).],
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

      [US-09],
      [As a parent, I want the event page to show date, time, venue, minimum age and a short description at the top, so that I can decide without going back to the list (HE-6).],
      [P1], [MVP],
      [Given an event, when I open its page, then date, time, venue, minimum age and description appear before the prices.],

      [US-10],
      [As a parent, I want to see ticket prices per type and what each pack covers, so that I know what the outing will cost (HE-3, HE-7).],
      [P1], [MVP],
      [Given an event with adult, child, senior, and family tickets, when I open its page, then each price shows its type and who it covers, in one currency format.],

      [US-11],
      [As an older visitor, I want to see the venue's accessibility conditions (stairs, lift, seating, accessible toilets), so that I know before leaving home whether I can manage the visit (HE-9).],
      [P3], [MVP],
      [Given a venue with recorded conditions, when I open an event there, then I see each condition as yes, no or unknown.],

      [US-12],
      [As a visitor without a car, I want to see the nearest bus stop and walking distance, so that I can plan how to get there.],
      [P3], [Release 2],
      [Given a venue with a recorded bus stop, when I open its event, then I see the stop name and the walking distance.],

      [US-13],
      [As a visitor, I want event times shown apart from the venue's opening hours, so that I don't confuse the two (HE-7).],
      [P1], [Release 2],
      [Given an event inside a venue with opening hours, when I open its page, then "Event date and time" and "Opening hours" appear as separate fields.],
    )
  },
) <tab:us-b>
