// Selected use cases: one file per use case.

== Selected Use Cases
We selected the four use cases that carry the MVP slice of the story map (@fig:story-map), shaded in the use case diagram (@fig:use-case-diagram). @tab:uc-map links each one to its story map activity and its stories. UC-01 and UC-04 serve visitors (Personas 1 and 3): choosing an event, and understanding the exhibition through its curated article, read or listened to. UC-02 and UC-03 cover the community, the core of Artiminium: a member submits a sub-publication and a curator reviews it before it becomes visible.

#figure(
  kind: table,
  caption: [Selected use cases, their story map activities and their user stories.],
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, 1.3fr, auto, 1.2fr, 1.3fr, 1.3fr),
      align: left + top,
      inset: 5pt,
      stroke: 0.5pt + gray,
      fill: (_, y) => if y == 0 { luma(230) },
      table.header([*ID*], [*Use case*], [*Primary actor*], [*Story map activity*], [*MVP stories*], [*Later releases (Variations)*]),
      [UC-01], [Choose an Event to Attend], [Visitor (P1, P3)], [A. Discover events, B. Evaluate an event], [US-01, US-02, US-03, US-09, US-10, US-11], [US-04 to US-08, US-12, US-13, US-16, US-17],
      [UC-02], [Submit a Sub-publication], [Member (P2)], [F. Share an opinion], [US-24, US-25, US-26, US-27], [US-28, US-29],
      [UC-03], [Review a Sub-publication], [Curator], [G. Curate and moderate], [US-34, US-35, US-36], [US-28, US-30, US-38],
      [UC-04], [Read a Curated Article], [Visitor (P1, P3)], [E. Learn about the art], [US-20, US-21, US-25], [US-22, US-23],
    )
  },
) <tab:uc-map>

Together they cover 15 of the 19 MVP stories. Two more, sharing an event (US-14) and the ticket link (US-15), appear as extensions 4b and 4c of UC-01. The remaining two, registering an event (US-32) and publishing a curated article (US-33), are simple data entry by the curators and were not worked out in full. The four use cases also cover the three affinity groups of Milestone 1: event discovery (UC-01), critical expression and moderation (UC-02 to UC-04), and accessibility through the venue conditions in UC-01 and the audio version in UC-04.

Each use case stays within the scope of Artiminium. Buying tickets, for example, happens on the venue's ticket site: UC-01 only opens that site (extension 4c) and does not describe what happens there, which Artiminium cannot detect or solve. Stories from later releases are kept out of the flows and listed in the Variations section of each use case.


#include "diagrams.typ"

#pagebreak()
#include "uc_01_choose_event.typ"

#pagebreak()
//#include "uc_02_read_article.typ"
#include "uc_02_submit_subpublication.typ"

#pagebreak()
//#include "uc_03_submit_subpublication.typ"
#include "uc_03_review_subpublication.typ"

#pagebreak()
//#include "uc_04_review_subpublication.typ"
#include "uc_04_read_article.typ"