// INVEST evaluation of the 38 user stories (Wake, 2003).

== INVEST Evaluation

Every user story was checked against the six INVEST criteria (Wake, 2003): *Independent*, *Negotiable*, *Valuable*, *Estimable*, *Small* and *Testable*. @tab:invest shows the result. A tick means the story meets the criterion; a warning sign means it meets it only partly, and the reason is given in the last column. Most stories meet all six criteria; the weaknesses found are explained below the table.

// Flags: one character per criterion, in the order I N V E S T. "1" = meets it, "0" = partly.
#let invest-rows = (
  ("US-01", "111111", []),
  ("US-02", "111111", []),
  ("US-03", "111111", []),
  ("US-04", "101111", [Criterion fixes the UI ("chips")]),
  ("US-05", "111011", [Needs step-free data for every venue]),
  ("US-06", "111111", []),
  ("US-07", "111111", []),
  ("US-08", "011111", [Overlaps US-04 ("Clear filters")]),
  ("US-09", "111111", []),
  ("US-10", "111111", []),
  ("US-11", "111011", [Needs accessibility data for every venue]),
  ("US-12", "111011", [Needs bus stop data for every venue]),
  ("US-13", "011111", [Overlaps US-09 (event time)]),
  ("US-14", "111111", []),
  ("US-15", "111111", []),
  ("US-16", "111111", []),
  ("US-17", "111110", [Reminder depends on the user's calendar]),
  ("US-18", "111111", []),
  ("US-19", "111011", [Needs a list of pieces from each venue]),
  ("US-20", "111110", ["For non-specialists" is not tested]),
  ("US-21", "111011", [Recorded audio or text-to-speech not decided]),
  ("US-22", "111101", [Affects every screen]),
  ("US-23", "111111", []),
  ("US-24", "111111", []),
  ("US-25", "011111", [Needs approved sub-publications (US-35)]),
  ("US-26", "011111", [Needs an account (US-24) and an article (US-33)]),
  ("US-27", "011111", [Needs submitted sub-publications (US-26)]),
  ("US-28", "011111", [Needs approval (US-35)]),
  ("US-29", "011111", [Needs approval (US-35)]),
  ("US-30", "111111", []),
  ("US-31", "111111", []),
  ("US-32", "111101", [Many fields in one story]),
  ("US-33", "111111", []),
  ("US-34", "111111", []),
  ("US-35", "011111", [Needs submitted sub-publications (US-26)]),
  ("US-36", "011111", [Needs submitted sub-publications (US-26)]),
  ("US-37", "110111", [Institution not among the researched personas]),
  ("US-38", "111111", []),
)

#[
  #show figure: set block(breakable: true)
  #figure(
    kind: table,
    caption: [INVEST evaluation of the user stories (✓ meets the criterion, ! meets it partly).],
    {
      set text(size: 9pt)
      set par(justify: false)
      table(
        columns: (auto, auto, auto, auto, auto, auto, auto, 1fr),
        align: (left, center, center, center, center, center, center, left),
        inset: 4pt,
        stroke: 0.5pt + gray,
        fill: (_, y) => if y == 0 { luma(230) },
        table.header([*ID*], [*I*], [*N*], [*V*], [*E*], [*S*], [*T*], [*Note*]),
        ..invest-rows.map(r => (
          r.at(0),
          ..r.at(1).clusters().map(c => if c == "1" [✓] else [!]),
          r.at(2),
        )).flatten(),
      )
    },
  ) <tab:invest>
]

=== Main Weaknesses

*Independent.* The community stories form a chain: a member needs an account (US-24) to submit a sub-publication (US-26), which a curator must approve (US-35) before it can be read (US-25), notified (US-28) or shared (US-29). This dependency comes from the rule that nothing is published without review, so it cannot be removed. Instead, the whole chain was placed in the MVP, so that it is delivered together, and each story can still be built and tested on its own with example data. Two other pairs overlap: US-08 reuses the "Clear filters" action of US-04, and US-13 changes how US-09 shows the event time. Since US-08 and US-13 belong to later releases, they are built as extensions of the MVP stories they depend on.

*Estimable.* Five stories depend on data that Artiminium does not have yet: accessibility and step-free conditions (US-05, US-11), bus stops (US-12) and the list of pieces in each exhibition (US-19). Their size depends on how this data will be collected from the venues, which still has to be agreed. US-21 cannot be estimated until we decide whether articles are recorded or read by text-to-speech.

*Small.* US-32 asks the curator to register an event with all its practical information at once. If it proves too large for one iteration, it can be split into the basic event (title, date, venue), its prices, and its accessibility conditions. US-22 changes the text size on every screen, so its size grows with the number of screens.

*Valuable and Negotiable.* The value of every story comes from the personas of Milestone 1, which were not validated with real users. US-37 is the weakest case: cultural institutions were identified as stakeholders, but none was represented by a persona. US-04 is the only story whose criterion fixes a design detail (filters shown as "chips"); the chips come from heuristic HE-1, but the team is free to show the active filters in another way.

*Testable.* All stories have a Given/When/Then acceptance criterion with a clear result. Two only test part of the story: US-20 does not check that the article is understandable to non-specialists, which is the curators' editorial responsibility, and US-17 cannot check that the reminder is shown, because that depends on the user's own calendar.

=== Story Splitting

The stories of the MVP for Persona 1 came from splitting one large story, which matches Task 1 of the Milestone 1 cognitive walkthrough:

#quote(block: true)[_"As a parent, I want to find a family event for the weekend and buy tickets, so that my family has something to do."_]

This story is an epic: it cannot be estimated or tested as a whole and would not fit in one iteration. Following the steps of the walkthrough, it was split into six stories that each deliver value on their own: see the events by date (US-01), filter to this weekend (US-02), filter for children (US-03), see the practical information (US-09), see the prices per ticket type (US-10) and open the ticket site (US-15). Together they form the first release slice of activities A to C in the story map, and they are the stories behind UC-01.
