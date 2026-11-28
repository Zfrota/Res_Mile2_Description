#figure(
  kind: table,
  caption: [User stories for activity F, Share an opinion (steps: join the community, read the community, write a sub-publication, follow and share it).],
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

      [US-24],
      [As an art student, I want to create an account with my email, so that I can publish sub-publications under my name.],
      [P2], [MVP],
      [Given I have no account, when I sign up with a valid email and password, then my account is created and I am signed in.],

      [US-25],
      [As an art student, I want to read the approved sub-publications under a curated article, so that I see how others felt about the exhibition.],
      [P2], [MVP],
      [Given an article with approved and pending sub-publications, when I open it, then only the approved ones are listed, newest first.],

      [US-26],
      [As a registered user, I want to submit a sub-publication under a curated article, so that I can contribute my own critique.],
      [P2], [MVP],
      [Given I am signed in, when I submit a non-empty sub-publication, then it is saved as "Pending review" and I am told it will appear after review (HE-13).],

      [US-27],
      [As an author, I want to see the review status of my sub-publications, so that I know whether each one is live.],
      [P2], [MVP],
      [Given I submitted sub-publications, when I open "My sub-publications", then each shows Pending, Approved or Rejected.],

      [US-28],
      [As an author, I want a notification when my sub-publication is approved that opens it directly, so that I don't lose momentum.],
      [P2], [Release 2],
      [Given my sub-publication is approved, when I tap the notification, then the app opens on that sub-publication, not on the home page.],

      [US-29],
      [As an author, I want to share my published sub-publication on social media, so that my friends can join the discussion.],
      [P2], [Release 2],
      [Given an approved sub-publication of mine, when I tap "Share", then the message holds a link that opens it.],

      [US-30],
      [As a reader, I want to report an offensive sub-publication, so that the curators can remove it (HE-11).],
      [P1], [Release 2],
      [Given an approved sub-publication, when I report it with a reason, then it is flagged in the curators' queue.],

      [US-31],
      [As a reader, I want to leave a quick appreciation on a sub-publication, so that I can support its author without writing a reply.],
      [P2], [Later],
      [Given an approved sub-publication, when I tap "Appreciate", then its appreciation count rises by one, once per user.],
    )
  },
) <tab:us-f>
