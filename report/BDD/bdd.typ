// BDD scenarios (Gherkin) for UC-01 to UC-04, following the RS2026 BDD tutorial.
// The .feature files in BDD/features are copies of dev/artiminium/features.
// If a scenario changes, change it in dev/, run behave, and copy the file here again.

The scenarios specify the behaviour of each use case through concrete examples, written in Gherkin so that both the team and a non-technical reader can follow them. We followedrr the steps of the course's BDD tutorial: we wrote one feature file per use case, ran `behave` to list the undefined steps, created the step files and implemented them against a central data model until every scenario passed. The scenarios are therefore executable acceptance tests, not only documentation. The code is in the `dev/artiminium` folder of the repository.

== Approach

*From use cases to scenarios.* Each feature file starts with the user story of its use case and holds one scenario for the main flow and one for each exception we could test, plus the alternative flows and business rules that needed an example. Every scenario is tagged with its use case (`@UC-01` to `@UC-04`) and its kind of flow (`@main`, `@alternative`, `@exception` or `@business-rule`), and its name gives the step or extension number it comes from. Scenario outlines are used where one rule needs several examples, such as the meaning of "This weekend" on different days (UC-01 BR-02).

*Concrete examples.* The scenarios use fixed dates, real-looking events in Coimbra, prices in euros and the exact messages the user sees ("No events found", "Pending review"). The terms are those of the glossary in the Domain-Driven Design chapter.

*Central data model.* As the tutorial recommends, the whole state of the application lives in one class, `Artiminium` (@tab:bdd-model). Its methods are the core operations that the steps call; writing the steps is what showed which methods were needed.

#figure(
  kind: table,
  caption: [Core methods of the central data model and the use cases that need them.],
  {
    set text(size: 10pt)
    set par(justify: false)
    table(
      columns: (auto, 1fr, auto),
      align: (left + top, left + top, left + top),
      inset: 6pt,
      stroke: 0.5pt + gray,
      fill: (_, y) => if y == 0 { luma(230) },
      table.header([*Method*], [*Responsibility*], [*Use case*]),
      [`list_events`], [Upcoming published events, filtered by this weekend and kids, ordered by date.], [UC-01],
      [`open_event`], [The event page: header, prices, accessibility and ticket option.], [UC-01],
      [`ticket_option`], [The ticket button, or the free-entry or at-the-venue message.], [UC-01],
      [`open_article`, `listen`], [The curated article with its approved sub-publications, and its audio.], [UC-02],
      [`create_account`], [A member account, with a valid email and password.], [UC-03],
      [`submit_subpublication`], [Saves a sub-publication as "Pending review".], [UC-03],
      [`review_queue`], [Pending sub-publications, oldest first, for curators only.], [UC-04],
      [`approve`, `reject`], [Decides once on a sub-publication; a rejection needs a reason.], [UC-04],
    )
  },
) <tab:bdd-model>

== Scenarios

#show raw.where(block: true): set text(size: 7.5pt)
#show raw.where(block: true): block.with(fill: luma(246), inset: 8pt, radius: 3pt, width: 100%)

=== UC-01: Choose a Family Event for the Weekend
#raw(read("features/choose_event.feature"), lang: "gherkin", block: true)

=== UC-02: Read a Curated Article
#raw(read("features/read_article.feature"), lang: "gherkin", block: true)

=== UC-03: Submit a Sub-publication
#raw(read("features/submit_subpublication.feature"), lang: "gherkin", block: true)

=== UC-04: Review a Sub-publication
#raw(read("features/review_subpublication.feature"), lang: "gherkin", block: true)

== Traceability

@tab:bdd-trace links every scenario to the flow of the use case it tests and to its user stories. Each use case has a scenario for its main flow and at least one for an exception flow.

#[
  #show figure: set block(breakable: true)
  #figure(
    kind: table,
    caption: [Traceability from scenarios to use case flows and user stories.],
    {
      set text(size: 9pt)
      set par(justify: false)
      table(
        columns: (1fr, auto, auto),
        align: (left + top, left + top, left + top),
        inset: 5pt,
        stroke: 0.5pt + gray,
        fill: (_, y) => if y == 0 { luma(230) },
        table.header([*Scenario*], [*Use case flow*], [*User stories*]),
        table.cell(colspan: 3, fill: luma(245))[*UC-01 Choose a Family Event for the Weekend*],
        [The parent finds a weekend event for children and opens the ticket site], [Main flow, steps 1-14], [US-01, 02, 03, 09, 10, 11, 15],
        ["This weekend" depends on the current day (3 examples)], [BR-02], [US-02],
        [An event without a ticket link shows a message (2 examples)], [Alternatives 13b, 13c], [US-15 (US-16)],
        [No event matches both filters], [Exception 6a], [US-08],
        [There are no upcoming events], [Exception 2a], [US-01],
        [The chosen event is no longer available], [Exception 8a], [US-09],
        [Missing prices and accessibility are never left blank], [Exceptions 10a, 12a], [US-10, US-11],
        table.cell(colspan: 3, fill: luma(245))[*UC-02 Read a Curated Article*],
        [The parent reads the article and the approved sub-publications], [Main flow, steps 1-6], [US-20, US-25],
        [The parent listens to the article and pauses it], [Alternatives 3a, 3b], [US-21],
        [No sub-publication has been approved yet], [Alternative 4a], [US-25],
        [An event without a curated article does not offer one], [BR-01], [US-20],
        [The audio cannot be played], [Exception 3c], [US-21],
        table.cell(colspan: 3, fill: luma(245))[*UC-03 Submit a Sub-publication*],
        [A signed-in member submits a sub-publication and follows its status], [Main flow, steps 1-6], [US-26, US-27],
        [A visitor without an account is asked to sign in and creates one], [Alternative 2a], [US-24, US-26],
        [A sub-publication with an empty field is not submitted (2 examples)], [Exception 4a], [US-26],
        [An account cannot be created with an invalid email], [Exception (US-24 criterion)], [US-24],
        table.cell(colspan: 3, fill: luma(245))[*UC-04 Review a Sub-publication*],
        [The curator approves the oldest sub-publication], [Main flow, steps 1-7], [US-34, US-35],
        [The curator rejects a sub-publication with a reason], [Alternative 5a], [US-36],
        [A rejection without a reason is not accepted], [Exception 5b], [US-36],
        [Another curator has already decided], [Exception 6a], [US-35],
        [The review queue is empty], [Exception 2b], [US-34],
        [A member who is not a curator cannot approve], [BR-01], [US-35],
      )
    },
  ) <tab:bdd-trace>
]

Three exception flows have no scenario: the events list (UC-01 2b) or the article (UC-02 2a) cannot be loaded, and the submission fails (UC-03 4b). All three are caused by the network, which belongs to the user interface and is not part of the central data model.

== Results

Running `behave` on the four feature files gives *4 features, 26 scenarios and 212 steps passed*, with no failures or undefined steps. To check that the scenarios really test the rules and do not pass by accident, we broke two business rules in the model on purpose. When pending sub-publications were shown to readers, 5 scenarios failed. When a rejection was accepted without a reason, exactly the scenario for exception 5b of UC-04 failed. In both cases the model was restored and all scenarios passed again.

The scenarios focus on the rules that are easiest to get wrong. The examples for "This weekend" fix its meaning on a Wednesday, a Saturday and a Sunday (UC-01 BR-02); the scenario with two curators checks that the first decision on a sub-publication is the one that counts (UC-04 BR-04); and the account-creation scenario comes directly from the acceptance criterion of US-24.
