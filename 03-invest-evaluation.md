# INVEST Evaluation: Persona 1 Stories

> **Status:** first-pass, AI-assisted draft. The team should challenge each mark, especially **E** and **S**, which need the team's own estimates.

Criteria follow Wake (2003): **I**ndependent, **N**egotiable, **V**aluable, **E**stimable, **S**mall, **T**estable.

**Legend:** ✓ = met, ⚠ = met with a known weakness (see Notes).

## Checklist

| Story | I | N | V | E | S | T | Notes |
|---|:-:|:-:|:-:|:-:|:-:|:-:|---|
| US-01 Browse events | ✓ | ✓ | ✓ | ⚠ | ⚠ | ✓ | Effort depends on how event data is obtained |
| US-02 Filter by weekend | ⚠ | ✓ | ✓ | ✓ | ✓ | ✓ | Needs US-01 |
| US-03 Filter by child's age | ⚠ | ✓ | ✓ | ✓ | ✓ | ✓ | Needs US-01 and age data |
| US-04 Filter free events | ⚠ | ✓ | ✓ | ✓ | ✓ | ✓ | Needs US-01 and price data |
| US-05 Search by name | ⚠ | ✓ | ✓ | ✓ | ✓ | ✓ | Needs US-01 |
| US-06 See and clear filters | ⚠ | ✓ | ✓ | ✓ | ✓ | ✓ | Needs at least one filter |
| US-07 Date, time, venue | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| US-08 Prices by ticket type | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| US-09 Recommended age | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| US-10 Curated article | ⚠ | ✓ | ✓ | ⚠ | ✓ | ✓ | Needs published content and curator review |
| US-11 Details confirmed | ✓ | ✓ | ✓ | ⚠ | ✓ | ✓ | Daily confirmation process with institutions is undefined |
| US-12 Send to family | ⚠ | ✓ | ✓ | ✓ | ✓ | ✓ | Needs an event page |
| US-13 Official ticket page | ⚠ | ✓ | ✓ | ✓ | ✓ | ✓ | Needs an event page and provider links |
| US-14 Download guide | ⚠ | ✓ | ✓ | ⚠ | ✓ | ✓ | Depends on who produces guides |
| US-15 Create account | ✓ | ⚠ | ⚠ | ✓ | ✓ | ✓ | Enabler: its value only appears through US-16 |
| US-16 Comment | ⚠ | ✓ | ✓ | ⚠ | ✓ | ✓ | Needs US-10, US-15 and a moderation process |
| US-17 Report comment | ⚠ | ✓ | ✓ | ✓ | ✓ | ✓ | Needs US-16 and a moderator queue |

## Main weaknesses

1. **Independence.** Most ⚠ marks come from a shared foundation: filters need the list, and event actions need an event page. These dependencies are ordered in the story map rather than removed. US-15 → US-16 → US-17 is the strongest chain.
2. **Value is argued, not validated.** M1 had no external client, and its personas and evaluations did not involve real users. Every **V** mark is therefore a hypothesis until checked with at least one real parent.
3. **Estimability depends on data.** US-01, US-11 and US-14 cannot be estimated reliably until the team knows how institutions will supply information, a risk already raised in M1 (p. 4).
## Splitting example

M1's walkthrough Task 1 (p. 27) is too large to be a story:

> *As a parent, I want to find a family-friendly weekend event and buy tickets, so that we can go out together.*

| Criterion | Problem before splitting |
|---|---|
| Independent | Bundles discovery, evaluation and ticketing |
| Negotiable | "Buy tickets" fixes a solution that M1 places out of scope |
| Valuable | Valuable overall, but nothing can be delivered part-way |
| Estimable | Unknown filters, data and ticket integration |
| Small | Covers several screens and an external system |
| Testable | "Family-friendly" has no pass/fail definition |

**Split by workflow step, then by data rule:**

| Part of the epic | Resulting stories |
|---|---|
| Find | US-01 Browse events |
| "weekend" | US-02 Filter by weekend |
| "family-friendly" | US-03 Filter by child's age, US-09 See recommended age |
| Check details | US-07 Date, time, venue; US-08 Prices |
| "buy tickets" | US-13 Open official ticket page (rewritten to respect scope) |

The split also replaces the vague "family-friendly" with a testable rule: the event's minimum recommended age is at or below the child's age.

## M1 findings deliberately not turned into stories

| Finding | Decision | Reason |
|---|---|---|
| Lost ticket emails (SM, AM) | Excluded | Tickets stay with the ticket platform (M1 scope) |
| In-app payment | Excluded | Out of scope (M1, p. 2) |
| No back navigation (HE#5) | Design constraint | Applies to every screen rather than one user goal |
| Button hierarchy (HE#17) | Design constraint | Visual fix, no separate user goal |
| Text size and contrast (HE#16) | Deferred to Persona 3 | Evidence comes from older users |
| Accessibility details (HE#9) | Deferred to Persona 3 | Belongs to that persona's journey |
| Help and contact (HE#15) | Deferred | Not on Persona 1's critical path |
| Audio articles (HE#12) | Deferred to Persona 3 | Comes from that persona's need |
