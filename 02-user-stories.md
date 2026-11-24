# User Stories: Persona 1 Family Outing

> **Status:** first-pass, AI-assisted draft for team review. Items marked **[Decide]** are not settled by M1.

**Source codes (Milestone 1):** SM = Persona 1 sequence model (pp. 6-7), AM = artifact model (p. 8), CM = cultural model (p. 9), AD = affinity diagram (pp. 20-21), HE#n = heuristic problem n (pp. 24-26), WT = walkthrough step (p. 27).

## 1. Find events

### US-01: Browse upcoming events
As a parent, I want to see upcoming cultural events in Coimbra in one list, so that I do not have to search several websites.

**Source:** SM "need to search on multiple websites"; AD "search across multiple websites"

- Only events that have not ended are listed, soonest first.
- Each card shows title, full venue name, next date, price summary and recommended age.
- If no events are available, the list says so.

### US-02: Filter by weekend
As a parent, I want to show only events open this weekend, so that I can plan a family outing quickly.

**Source:** SM "no filtering options"; AD "weekend schedules"; WT 1.4

- The filter covers the next Saturday and Sunday, or the current weekend if today is one of those days.
- A multi-day exhibition is included only if it is open on at least one of those days.
- Each result shows which weekend day(s) it is open.

### US-03: Filter by child's age
As a parent, I want to enter my child's age, so that I only see events suitable for them.

**Source:** SM "age suggestions are not provided"; AM "Is this suitable for 8-year-old kids?"

- Results include events whose minimum recommended age is at or below the age entered.
- Events with no age information are not presented as suitable. They appear separately, labelled "Age not stated".
- Ages outside 0-17 are rejected with a message.

### US-04: Filter free events
As a parent, I want to show only free events, so that I can plan an outing within our budget.

**Source:** HE#2

- Only events with a €0 price for every ticket type are shown.
- Events with no price information are excluded.
- Free events that still need a reserved ticket are labelled "Free, ticket required" (M1, p. 5 note).

### US-05: Search by name
As a parent, I want to search for an event, venue or artist by name, so that I can find something I have heard about.

**Source:** AD "I forget the details and don't know where to look"

- Matching ignores letter case and Portuguese accents ("Sao Francisco" finds "São Francisco").
- Partial words match.
- If nothing matches, the page says so and offers to clear the search (HE#14).

### US-06: See and clear filters
As a parent, I want to see which filters are active and clear them, so that I know why the list changed.

**Source:** HE#1, HE#14; WT 1.2

- Each active filter appears as a removable chip.
- The number of matching events is shown and updates when filters change.
- With no matches, the page shows "No events found" and a "Clear filters" action.

## 2. Evaluate an event

### US-07: See date, time and venue
As a parent, I want to see when and where an event happens, so that I can check that it fits our plans.

**Source:** SM "description is not provided or is too simple"; HE#6, HE#7

- The event page shows title, full venue name and address.
- Single events show date and start time, for example "Sat 12 Dec, 15:00".
- Exhibitions show their date range and opening hours, labelled as opening hours.

### US-08: See prices by ticket type
As a parent, I want to see the price of each ticket type, so that I can work out what the family will pay.

**Source:** AD "how much family tickets cost"; AM price details hidden; HE#3, HE#7

- Each ticket type is listed with its price in the format "€4".
- A family pack states who it covers, for example "2 adults + 2 children".
- If prices are unknown, the page shows "Price not available" rather than a blank or €0.

### US-09: See recommended age
As a parent, I want to see an event's recommended age, so that I can judge whether it suits my children.

**Source:** SM "age suggestions are not provided"; HE#4

- The age is shown as "Ages 5+" or "All ages".
- If unknown, the page shows "Age not stated".

### US-10: Read a curated article
As a parent, I want to read a curated article about an event, so that I can explain the art to my children.

**Source:** AD "explanatory articles... to teach art concepts to my children"; CM

- The event page links to each published curated article about it.
- Each article shows its title, author and estimated reading time.
- If no article exists, the link is not displayed.
- Articles are written for non-specialists, meaning readers with no specific knowledge of art. Before publication, a curator confirms that each specialist art term is either avoided or explained in plain language where it first appears.

### US-11: See when details were confirmed
As a parent, I want to see when event details were last confirmed, so that I can trust them before we travel.

**Source:** SM "outdated", "wrong information"; flow model

- The event page shows the last confirmed date and the information source.
- A cancelled event is clearly labelled and its ticket link is removed.
- Event details are reconfirmed every day.
- If details were last confirmed more than 24 hours ago, the page shows "Check with the venue before travelling".

## 3. Decide with family

### US-12: Send event to family
As a parent, I want to send an event to my family through WhatsApp, so that we can decide together.

**Source:** SM "send information about the event to the family/friends"; flow model

- The event page offers a share action that includes WhatsApp.
- The shared message includes event title, date and link.
- The link opens the event page without requiring an account.

## 4. Get tickets

### US-13: Open official ticket page
As a parent, I want to go to the event's official ticket page, so that I can get our tickets.

**Source:** SM "click on the link to the ticket platform"; HE#8; WT 1.5; scope (M1, p. 2)

- The action is labelled "Get tickets (opens ticket site)" and sits next to the price.
- It opens the ticket provider's page for that event. Artiminium takes no payment.
- If the event has no online tickets, the page explains how to attend.
- Artiminium does not display live ticket availability. Availability is shown only on the ticket provider's page.

## 5. Visit

### US-14: Download event guide
As a parent, I want to download the event guide before we go, so that we can use it where the connection is poor.

**Source:** SM "not a centralized place"; AM "low connection", "no art context"; HE#10

- The download label states the format, size and language, for example "Guide (PDF, 1 MB, PT)".
- A confirmation with an "Open" action appears when the download finishes.
- A failed download shows an error and a retry action.
- If no guide exists, the action is not displayed.

## 6. Share experience

### US-15: Create an account
As a parent, I want to create an account, so that my opinions are attributed to me.

**Source:** HE#13; WT 4.3

- Registration requires a display name, a unique email and a password.
- Browsing and reading never require an account.
- An already-registered email is rejected with a message.

### US-16: Comment on an article
As a signed-in parent, I want to comment on an article, so that I can share our experience without noise.

**Source:** SM "express opinion", "aggressive comments"; HE#13

- A signed-out reader is asked to sign in and returns to the same article afterwards.
- Empty comments are rejected.
- A valid comment appears publicly as soon as it is sent.
- Moderators review comments after publication, and a comment they remove is no longer publicly visible.

### US-17: Report a comment
As a reader, I want to report an offensive comment, so that the discussion stays respectful.

**Source:** HE#11; AM "unmoderated hostility"

- Each published comment has a "Report" action.
- A report requires a reason from a fixed list.
- The reporter sees a confirmation, and the comment enters the moderator queue.
- One account can report the same comment only once.
