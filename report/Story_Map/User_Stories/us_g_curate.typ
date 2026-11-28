#figure(
  kind: table,
  caption: [User stories for activity G, Curate and moderate (steps: publish events, publish curated articles, review sub-publications).],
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

      [US-32],
      [As a curator, I want to register an event with its practical information (date, venue, prices, age, accessibility, ticket link), so that it appears in the events list.],
      [Cur], [MVP],
      [Given I fill all required fields, when I publish the event, then it appears in the list on its date.],

      [US-33],
      [As a curator, I want to publish a curated article linked to an event, so that visitors can understand the exhibition.],
      [Cur], [MVP],
      [Given a draft article linked to an event, when I publish it, then it is reachable from that event's page.],

      [US-34],
      [As a curator, I want to see pending sub-publications oldest first, so that no author waits longer than necessary.],
      [Cur], [MVP],
      [Given three pending sub-publications, when I open the review queue, then they are listed by submission time, oldest first.],

      [US-35],
      [As a curator, I want to approve a sub-publication, so that it becomes visible under its article.],
      [Cur], [MVP],
      [Given a pending sub-publication, when I approve it, then it appears under the article and its status changes to Approved.],

      [US-36],
      [As a curator, I want to reject a sub-publication with a reason, so that the author understands why.],
      [Cur], [MVP],
      [Given a pending sub-publication, when I reject it with a reason, then its status changes to Rejected and the author sees the reason.],

      [US-37],
      [As a cultural institution, I want to submit my own events for review, so that my programme reaches the platform without waiting for the curators.],
      [Inst], [Later],
      [Given an institution account, when I submit an event, then it enters the curators' queue as Pending.],

      [US-38],
      [As a curator, I want to see how long each submission has waited, so that I can keep moderation fast.],
      [Cur], [Release 2],
      [Given pending sub-publications, when I open the queue, then each shows the time since submission.],
    )
  },
) <tab:us-g>
