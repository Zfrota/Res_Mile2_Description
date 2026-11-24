# Story Map: Persona 1 Family Outing

> **Status:** first-pass, AI-assisted draft for team review.

**Persona:** Persona 1, a 45-year-old parent who enjoys culture without being a specialist and plans outings for the family.

**Journey goal:** choose a suitable cultural event in Coimbra, attend it with the family and share the experience.

**Trigger (M1, p. 6):** the family has no plans for the weekend.

## Map

Read left to right for the journey and top to bottom for priority. Each row below the steps is a release.

| | 1. Find events | 2. Evaluate an event | 3. Decide with family | 4. Get tickets | 5. Visit | 6. Share experience |
|---|---|---|---|---|---|---|
| **User steps** | Browse, narrow down | Check details, read context | Send to family, agree | Leave for ticket site | Use context on-site | Comment, react |
| **R1: Plan the outing** | US-01 Browse upcoming events<br>US-02 Filter by weekend<br>US-03 Filter by child's age | US-07 See date, time and venue<br>US-08 See prices by ticket type<br>US-09 See recommended age | US-12 Send event to family | US-13 Open official ticket page | | |
| **R2: Trust and understand** | US-04 Filter free events<br>US-05 Search by name<br>US-06 See and clear filters | US-10 Read a curated article<br>US-11 See when details were confirmed | | | US-14 Download event guide | |
| **R3: Join the conversation** | | | | | | US-15 Create an account<br>US-16 Comment on an article<br>US-17 Report a comment |

## Why the releases are cut this way

- **R1** resolves the first and most repeated breakdown: details scattered across sites. On its own, it lets a parent go from "no plans" to the ticket page.
- **R2** addresses the next breakdowns: outdated information, no explanation for children, and no context during the visit. It depends on curated content and institutional data, so it carries more delivery risk.
- **R3** comes last because it needs accounts and a working moderation process. M1 warns that slow moderation would discourage participation, so comments should not launch before that process exists.

**Trade-off:** R1 does not reach steps 5 and 6, so it is not a thin slice across the whole backbone as Patton recommends. The full journey is only covered once R3 ships.
