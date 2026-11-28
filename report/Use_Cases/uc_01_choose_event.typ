#import "uc_helpers.typ": *

== UC-01: Choose an Event to Attend

#uc-info(
  [*Related user stories*], [US-01, US-02, US-03, US-09, US-10, US-11  (later releases under Variations)],
  [*Scope and Level*], [Artiminium (web platform). User goal.],
  [*Primary actor*], [Visitor, with or without an account (Personas 1 and 3)],
  [*Secondary actors*], [None in the main flow. The venue's ticket site is reached only through extension 4c; buying and paying happen there, outside Artiminium.],
  [*Description*], [The visitor opens the list of upcoming events in Coimbra, narrows it to this weekend and to events suitable for children, and opens one event. The visitor reads its practical information (date, time, venue, minimum age, description), the price of each ticket type and the venue's accessibility conditions, and decides whether to attend without checking any other website. The use case only reads published events; no data is changed.],
  [*Stakeholders and interests*], [
    - *Visitor:* wants to find, in a few minutes, an event that suits them, with complete and reliable practical information without checking several websites.
    - *Family members with reduced mobility:* need the accessibility conditions to be correct.
    - *Cultural institution:* want their events to be found by families and visitors to arrive with the right expectations.
    - *Curators:* want the events they publish to be shown completely and correctly.
  ],
  [*Trigger*], [The visitor wants a cultural event to attend, e.g. the family has no plans for the weekend.],
  [*Preconditions*], [None. No account is needed.],
  [*Postconditions*], [
    *Success guarantee:* the visitor has seen the practical information, prices and accessibility conditions of an event that matches the chosen filters, and has decided whether to attend.

    *Minimal guarantee:* no data is changed. Information that is missing is shown as not available, never as an empty field.
  ],
)

/*
#uc-flow(
  [Main flow of UC-01, Choose a Family Event for the Weekend.],
  [*1.* The parent opens the events list.],
  [*2.* The system shows the upcoming published events ordered by date, each with title, venue, date and lowest price.],
  [*3.* The parent selects "This weekend".],
  [*4.* The system shows only the events on the coming Saturday or Sunday.],
  [*5.* The parent selects "Kids".],
  [*6.* The system shows only the events from step 4 that are marked suitable for children.],
  [*7.* The parent opens one event.],
  [*8.* The system shows the event page with the date, time, venue, minimum age and a short description at the top.],
  [*9.* The parent scrolls to the prices.],
  [*10.* The system shows each ticket type (adult, child, senior, family) with its price and who it covers.],
  [*11.* The parent opens the accessibility section.],
  [*12.* The system shows each venue condition (stairs, lift, seating, accessible toilets) as yes, no or unknown.],
  [*13.* The parent decides the event suits the family and taps "Buy tickets (opens ticket site)".],
  [*14.* The system opens the venue's ticket site in a new page and keeps the event page open. The use case ends.],
) <tab:uc-01-flow>
*/

#uc-flow2(
  [UC-01 main flow.],
  actor: "Visitor",
  [1], [Asks to see the upcoming events.], [Shows the upcoming published events ordered by date and start time, each with title, venue, date and lowest price (BR-01, BR-02, BR-03).],
  [2], [Restricts the list to this weekend and to events suitable for children.], [Shows only the events that meet both filters (BR-04, BR-05, BR-06).],
  [3], [Selects one event.], [Shows date, time, venue, minimum age and a short description first (BR-07), then the price of each ticket type and who it covers (BR-08), then the venue's accessibility conditions (BR-09).],
  [4], [Decides that the event suits them.], [Keeps the event available to share or to go to the venue's ticket site (BR-10).],
  [5], [The use case ends.], [],
      
      
) <tab:uc-01-flow>

=== Alternative flows
/*
- *3a.* The parent selects "Kids" before "This weekend": the system applies the filters in that order, with the same result. Continues at step 7.
- *7a.* The parent finds no event that interests them and leaves the list. The use case ends without success.
- *11a.* The parent does not need the accessibility information: continues at step 13.
- *13a.* The event does not suit the family (for example, the minimum age or the price is too high): the parent goes back to the list, and the system shows it with the same filters. Returns to step 7.
- *13b.* The event is free and needs no ticket: the system shows "Free entry, no ticket needed" instead of the ticket button. The use case ends with success.
- *13c.* The event has no ticket link recorded: the system shows "Tickets available at the venue" instead of the ticket button (in Release 2, with the box office phone and hours, US-16). The use case ends with success.
*/
- *2a.* The visitor does not filter the list: continues at step 3.
- *2b.* The visitor removes one of the filters: the system shows the list with the remaining filter; returns to step 2 or continues at step 3.
- *3a.* The visitor opens the event from a link a family member shared (US-14): the use case starts at step 3.
- *4a.* The event does not suit the visitor (minimum age, price or accessibility): the visitor goes back; the system shows the filtered list again; returns to step 3.
- *4b.* The visitor wants to decide with family first: "Share an event" begins; the use case ends.
- *4c.* The visitor wants tickets now: "Go to ticket site" begins and the system opens the venue's ticket site in a new page (BR-10); the use case ends.

=== Exceptions
/*
- *2a.* There are no upcoming published events: the system shows "No events found". The use case ends without success.
- *2b.* The list cannot be loaded: the system shows an error message with a "Try again" button. If the parent tries again, returns to step 1; otherwise the use case ends without success.
- *6a.* No event matches both filters: the system shows "No events found" and a "Clear filters" button (US-08). If the parent clears the filters, returns to step 2; otherwise the use case ends without success.
- *8a.* The event is no longer available (it was cancelled or removed): the system shows "This event is no longer available" and a link to the list. Returns to step 2.
- *10a.* The event has no prices recorded: the system shows "Prices not available, check with the venue". Continues at step 11.
- *12a.* The venue has no accessibility conditions recorded: the system shows every condition as "unknown". Continues at step 13.
*/
- *1a.* The events cannot be loaded (e.g. no connection): the system shows an error with "Try again". The visitor retries and the flow returns to step 1, or leaves and the use case ends without success.
- *1b.* There are no upcoming published events: the system shows "No events found"; the use case ends without success.
- *2c.* No event meets the filters: the system shows "No events found". The visitor changes the filters and the flow returns to step 2, or leaves and the use case ends without success.
- *3b.* The event is no longer available (cancelled, removed or already over): the system shows "This event is no longer available" and the events list; returns to step 3, or the use case ends without success.
- *3c.* The event has no prices recorded: the system shows "Prices not available, check with the venue"; continues at step 4.
- *3d.* The venue has not recorded some accessibility conditions: the system shows each of them as "Unknown"; continues at step 4.


=== Extension at any step
- *\*a.* At any step the visitor closes the page or goes elsewhere: the use case ends without success; no data is changed.

=== Business rules
/*
- *BR-01:* Only published events whose date is today or later appear in the list, ordered by date and start time, earliest first.
- *BR-02:* "This weekend" means the next Saturday and Sunday. On a Saturday it means that Saturday and the next day; on a Sunday it means only that Sunday.
- *BR-03:* "Kids" shows only events that the curator marked as suitable for children. When several filters are selected, an event must meet all of them.
- *BR-04:* The lowest price in the list is the price of the cheapest ticket type of the event.
- *BR-05:* On the event page, date, time, venue, minimum age and description always appear before the prices.
- *BR-06:* All prices are shown in euros, in one format (for example, "12,00 €"), each with its ticket type and who it covers.
- *BR-07:* Each accessibility condition is shown as yes, no or unknown; a condition is never left blank.
- *BR-08:* The ticket button always states that it opens an external site, and the site opens in a new page so the event page is not lost.
- *BR-09:* Artiminium never takes payments, stores payment data or shows ticket availability; the venue's ticket site is responsible for the sale.
*/
- *BR-01.* Only published events that end today or later are listed.
- *BR-02.* The list is ordered by date and start time, earliest first.
- *BR-03.* The lowest price is the price of the cheapest ticket type; a free ticket is shown as "Free", and still has to be booked on the ticket site.
- *BR-04.* "This weekend" means the next Saturday and Sunday. On a Saturday it means that Saturday and the next day; on a Sunday, only that Sunday.
- *BR-05.* "Suitable for children" shows only events that the curator marked as such when publishing them; Artiminium sets no age threshold of its own.
- *BR-06.* When several filters are selected, an event must meet all of them to be listed.
- *BR-07.* Date, time, venue, minimum age and description always appear before the prices.
- *BR-08.* Each price shows its ticket type (adult, child, senior, family) and who it covers (e.g. "Family: 2 adults and 2 children"), in euros and in one format (e.g. "12,00 €").
- *BR-09.* Each accessibility condition (step-free access, lift, seating, accessible toilets) is shown as Yes, No or Unknown, never blank.
- *BR-10.* The ticket button says that it opens an external site, and opens it in a new page so the event page is not lost. Artiminium never takes payments or stores payment data.


=== Variations (later releases)

- *Step 1:* the visitor searches by artist name (US-07, Release 2).
- *Step 2:* filters for step-free venues (US-05) and free events (US-06), with the applied filters and the number of results shown (US-04), all Release 2; a "Clear filters" button when nothing matches (US-08, Later).
- *Step 3:* nearest bus stop (US-12) and event times shown apart from opening hours (US-13), Release 2.
- *Step 4:* box office phone and hours when there is no ticket link (US-16), and "Add to calendar" (US-17), Release 2.
