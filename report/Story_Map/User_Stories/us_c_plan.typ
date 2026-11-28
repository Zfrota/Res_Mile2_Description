
#figure(
  kind: table,
  caption: [User stories for activity C, Plan the visit (steps: decide with others, get tickets, remember the event).],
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

      [US-14],
      [As a parent, I want to share an event link through WhatsApp or other apps, so that my family can decide with me.],
      [P1], [MVP],
      [Given an event page, when I tap "Share" and pick an app, then the message holds the event title, date and a link that opens the event page.],

      [US-15],
      [As a visitor, I want a "Buy tickets" button that says it opens the venue's ticket site, so that I know I am leaving Artiminium (HE-8).],
      [P1], [MVP],
      [Given an event with a ticket link, when I tap "Buy tickets (opens ticket site)", then the ticket site opens in a new page.],

      [US-16],
      [As a visitor who does not buy online, I want to see the box office phone number and opening hours, so that I can buy tickets by phone or in person.],
      [P3], [Release 2],
      [Given a venue with a box office, when I open its event, then the phone number and box office hours are shown.],

      [US-17],
      [As a visitor who tends to forget details, I want to add the event to my calendar, so that I get a reminder before it starts.],
      [P3], [Release 2],
      [Given an event page, when I select "Add to calendar", then a calendar entry with title, date, time and venue is created.],
    )
  },
) <tab:us-c>
