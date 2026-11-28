// Domain-Driven Design: subdomains, bounded contexts, entities, domain events and glossary.
// Images exported from the Miro board.

The domain model describes Artiminium in the words its users and curators use, so that the same terms appear in the user stories, the use cases and the BDD scenarios. We built it in two steps: first we divided the domain into subdomains and bounded contexts (@fig:ddd-subdomains), then we identified the main entities and how they relate (@fig:ddd-entities).

== Subdomains

#figure(
  image("../assets/Images/domain_driven_design/My First Board - M2 Domain Model_ Subdomains.jpg", width: 100%),
  caption: [Artiminium subdomains, with the core domain at the centre and the domain events it produces.],
) <fig:ddd-subdomains>

The *core domain* is what makes Artiminium different from a venue website or a social network: bringing Coimbra's art events together in one place (*Sharing Art Events*) and letting the community discuss them through reviewed *sub-publications* (*Sub-publications on Events*). This is where the team should put its best effort.

Two *supporting subdomains* feed the core. *Get Events* collects events, either typed in by a person or gathered from the internet. *Filter / Curate Other Events* is where curators check those raw events and turn them into the curated events shown to the users. These parts are specific to Artiminium but are not what users come for.

Two *generic subdomains* are needed but are not specific to Artiminium: *User Account* (sign-up, sign-in and roles) and the *Biz Domain*, the business side of running the platform. Both could be solved with existing solutions.

#figure(
  kind: table,
  caption: [Subdomains and their type.],
  {
    set text(size: 10pt)
    set par(justify: false)
    table(
      columns: (auto, auto, 1fr),
      align: (left + top, left + top, left + top),
      inset: 6pt,
      stroke: 0.5pt + gray,
      fill: (_, y) => if y == 0 { luma(230) },
      table.header([*Subdomain*], [*Type*], [*Responsibility*]),
      [Sharing Art Events], [Core], [Show curated art events in one place, with their practical information.],
      [Sub-publications on Events], [Core], [Let art admirers publish critiques that curators review before they go live.],
      [Filter / Curate Other Events], [Supporting], [Check raw events and turn them into curated events.],
      [Get Events], [Supporting], [Collect events from manual entry and from the internet.],
      [User Account], [Generic], [Accounts, sign-in and roles (art admirer, curator).],
      [Biz Domain], [Generic], [Business side of running the platform.],
    )
  },
) <tab:ddd-subdomains>

== Bounded Contexts

We grouped the subdomains into three bounded contexts. Inside each one, every term has one meaning; between them, they only exchange identifiers and domain events.

- *Event Catalogue* (Sharing Art Events, Get Events, Filter / Curate Other Events): holds the ArtEvent and its ArtItems. Here an event is something with a date, a venue, prices and accessibility conditions. UC-01, UC-02 and UC-03 happen in this context.
- *Community* (Sub-publications on Events): holds the SubPublication and its review. Here an event is only the reference that a sub-publication is written about. UC-04 and UC-05 happen in this context.
- *Identity* (User Account): holds accounts and roles. The other two contexts only ask it who the user is and whether they are an art admirer or a curator.

The venues' ticket sites stay outside all contexts: Artiminium only links to them (UC-03).

== Entities

#figure(
  image("../assets/Images/domain_driven_design/My First Board - M2 Domain Model_ Entities.jpg", width: 65%),
  caption: [Main entities of the Artiminium domain and their relationships.],
) <fig:ddd-entities>

The *ArtEvent* is the centre of the model: it has the art items shown in it and the sub-publications written about it. An *ArtAdmirer* writes sub-publications, and a *Curator* reviews them before they become visible, which is the rule behind UC-04 and UC-05. A sub-publication changes its *review status* from "Pending review" to "Approved" or "Rejected", and only approved ones are shown to readers.

== Domain Events

Domain events mark the moments that matter to the business and that other parts of the system react to:

- *ArtEventPublished:* a curator publishes an event; it then appears in the filtered event feed (UC-01).
- *ArtEventStarted:* the event opens to the public, usually with a vernissage; it can trigger reminders and new sub-publications.

== Glossary

#figure(
  kind: table,
  caption: [Glossary of the ubiquitous language.],
  {
    set text(size: 10pt)
    set par(justify: false)
    table(
      columns: (auto, 1fr),
      align: (left + top, left + top),
      inset: 6pt,
      stroke: 0.5pt + gray,
      fill: (_, y) => if y == 0 { luma(230) },
      table.header([*Term*], [*Meaning*]),
      [ArtEvent (event)], [A cultural event in Coimbra (exhibition, concert, play) with a date, venue, prices, minimum age and accessibility conditions.],
      [ArtItem (piece)], [A work shown in an event, with its title, artist and description.],
      [Curated article], [An article about an event written by a curator for non-specialists. Sub-publications are written under it.],
      [Sub-publication], [A critique written by an art admirer under a curated article. It is only visible after a curator approves it.],
      [Review status], [The state of a sub-publication: "Pending review", "Approved" or "Rejected".],
      [Review queue], [The list of sub-publications waiting for a curator, oldest first.],
      [ArtAdmirer (member)], [A user with an account who writes sub-publications. The use cases call this role "member".],
      [Curator], [A member of the Artiminium team who publishes events and articles and reviews sub-publications.],
      [Visitor], [Anyone using Artiminium without an account; can find and check events but cannot write.],
      [Venue], [The place where an event happens, with its opening hours and accessibility conditions.],
      [Ticket site], [The venue's external site where tickets are bought. Artiminium only links to it.],
      [Filtered event feed], [The list of curated events shown to users, which they can filter by date and audience.],
      [Vernissage], [The opening of an exhibition, which marks the ArtEventStarted event.],
    )
  },
) <tab:glossary>
