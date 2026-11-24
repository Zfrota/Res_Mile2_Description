# Use Cases: Persona 1 Family Outing

> **Status:** first-pass, AI-drafted from `Use_Case_Template.txt` for team review. Each use case ends with a list of anything added beyond its user story, so the team can keep or remove it.

---

# UC-01: Find a Weekend Event for the Family

**2. Related user story:** US-02: As a parent, I want to show only events open this weekend, so that I can plan a family outing quickly.

**Affinity group:** Event Discovery, Scheduling and Practical Information

**3. Scope and level:** Artiminium platform; user goal.

**4. Primary actor:** Parent (Persona 1).

**5. Secondary actors:** None. Cultural institutions and event organisers supply event data before this use case starts, so they are stakeholders only.

**6. Description:** The parent opens the list of upcoming cultural events in Coimbra and applies the weekend filter. The system works out the target weekend and shows only the events open on at least one of its days, indicating which day(s) each is open. The parent reviews the results and opens the event that interests them. The parent finishes with a suitable event identified for the family. No event data is changed, and no account is needed.

**7. Stakeholders and interests:**

| Stakeholder | Interest |
|---|---|
| Parent | Quickly find events the family can attend this weekend |
| Family | Receive options that fit their weekend |
| Cultural institutions | Have their events shown accurately to the right audience |
| Event organisers | Reach more people and increase attendance |

**8. Trigger:** The family has no plans for the weekend, and the parent decides to look for a cultural event.

**9. Preconditions:**
- The parent has a device with an internet connection.
- The event list feature is available.

**10. Postconditions:**
- **Success guarantee:** The parent has viewed the page of an event open during the target weekend.
- **Minimal guarantee:** No event data is changed, and any event shown as open this weekend meets BR-02.

**11. Main flow:**

| Actor | System |
|---|---|
| 1. The parent opens the events list. | 2. The system displays upcoming events, soonest first. |
| 3. The parent selects the weekend filter. | 4. The system determines the target weekend and displays the events open on at least one of its days, showing which day(s) each is open. |
| 5. The parent selects an event from the results. | 6. The system displays the event page. |
| | 7. The use case ends. |

**12. Alternative flows:**

- **2a. There are no upcoming events.**
  1. The system states that no events are available.
  2. The use case ends without success.
- **4a. No events are open during the target weekend.**
  1. The system shows "No events found" and a "Clear filters" action.
  2. If the parent selects "Clear filters", the system displays all upcoming events and the flow returns to step 3.
  3. Otherwise, the use case ends without success.
- **5a. None of the results suit the family.**
  1. The parent removes the weekend filter.
  2. The system displays all upcoming events, and the flow returns to step 3.

**13. Exceptions:**

- **2b. The event list cannot be loaded.**
  1. The system shows an error and a "Try again" action.
  2. If the parent retries, the flow returns to step 2.
  3. Otherwise, the use case ends without success.
- **4b. The filter cannot be applied.**
  1. The system keeps the current list and shows an error with a "Try again" action.
  2. If the parent retries, the flow returns to step 4.
  3. Otherwise, the use case ends without success.
- **6a. The event page cannot be loaded.**
  1. The system shows an error with "Try again" and "Back to results" actions.
  2. "Try again" returns to step 6, and "Back to results" returns to step 5.
  3. If the parent does neither, the use case ends without success.

**14. At any step:**

- **\*a. The parent leaves or closes the page.** The filter selection is discarded, and the use case ends without success.

**15. Business rules:**

- **BR-01:** The target weekend is the next Saturday and Sunday. If today is Saturday or Sunday, it is the current weekend, counting only today and any remaining day.
- **BR-02:** A multi-day exhibition is included only if it is open on at least one day of the target weekend.
- **BR-03:** Events that have ended are never listed.
- **BR-04:** Each result shows which target weekend day(s) it is open.
- **BR-05:** Browsing events does not require an account.
- **BR-06:** Dates are calculated in Coimbra local time.

**Added beyond US-02 (keep or remove):**
- BR-01: on a Sunday, Saturday no longer counts.
- BR-06: Coimbra local time.
- Exceptions 2b, 4b and 6a (loading and filter errors).

---

# UC-02: Comment on an Article

**2. Related user story:** US-16: As a signed-in parent, I want to comment on an article, so that I can share our experience without noise.

**Affinity group:** Critical Expression, Content Creation, and Community Moderation

**3. Scope and level:** Artiminium platform; user goal.

**4. Primary actor:** Parent (Persona 1).

**5. Secondary actors:** None. Moderators review comments after publication, outside this use case, so they are stakeholders only.

**6. Description:** The parent opens a published article and chooses to write a comment. If not signed in, the parent signs in and returns to the same article. After the parent sends a valid comment, the system saves it and publishes it immediately under the parent's display name. A new comment is added to the platform's data, and moderators may review and remove it later.

**7. Stakeholders and interests:**

| Stakeholder | Interest |
|---|---|
| Parent | Share the family's experience in a respectful space |
| Other readers | Read useful opinions without noise or aggression |
| Moderators | Be able to review comments and remove inappropriate ones |
| Article author / curator | Receive discussion on their article |
| Artists and institutions | Be discussed respectfully |

**8. Trigger:** After reading an article or visiting the event, the parent wants to share an opinion.

**9. Preconditions:**
- The article is published.
- The parent has a device with an internet connection.

**10. Postconditions:**
- **Success guarantee:** The comment is saved, publicly visible on the article, attributed to the parent and available for moderator review.
- **Minimal guarantee:** No empty or partially saved comment is published, and existing comments are unchanged.

**11. Main flow:**

| Actor | System |
|---|---|
| 1. The parent opens a published article. | 2. The system displays the article, its published comments and a comment action. |
| 3. The parent selects the comment action. | 4. The system confirms the parent is signed in and opens the comment field. |
| 5. The parent writes the comment. | 6. The system displays the written text. |
| 7. The parent sends the comment. | 8. The system validates, saves and publishes the comment, then displays it on the article. |
| | 9. The use case ends. |

**12. Alternative flows:**

- **4a. The parent is not signed in.**
  1. The system asks the parent to sign in.
  2. If the parent signs in, the system returns to the same article and the flow continues at step 3.
  3. If the parent has no account, they create one (US-15), and the flow continues at step 3.
  4. If the parent declines, the use case ends without success.
- **8a. The comment is empty.**
  1. The system rejects the comment and shows a message.
  2. The flow returns to step 5.

**13. Exceptions:**

- **2a. The article cannot be loaded.**
  1. The system shows an error and a "Try again" action.
  2. If the parent retries, the flow returns to step 2.
  3. Otherwise, the use case ends without success.
- **4b. Sign-in fails.**
  1. The system shows an error and lets the parent try again.
  2. A successful retry continues at step 3.
  3. If the parent gives up, the use case ends without success.
- **8b. The comment cannot be saved.**
  1. The system keeps the written text and shows an error with a "Try again" action.
  2. If the parent retries, the flow returns to step 7.
  3. Otherwise, the use case ends without success and nothing is published.
- **8c. The session has expired.**
  1. The system keeps the written text and asks the parent to sign in.
  2. After sign-in, the flow returns to step 7.
  3. If the parent declines, the use case ends without success.

**14. At any step:**

- **\*a. The parent cancels or leaves before step 8 completes.** No comment is published, and the use case ends without success.

**15. Business rules:**

- **BR-01:** Only signed-in users can post comments.
- **BR-02:** Empty comments are rejected. Text containing only spaces counts as empty.
- **BR-03:** A valid comment becomes public as soon as it is sent.
- **BR-04:** Moderators review comments after publication.
- **BR-05:** A comment removed by a moderator is no longer publicly visible.
- **BR-06:** Each comment shows its author's display name.

**Added beyond US-16 (keep or remove):**
- BR-02: spaces-only text counts as empty.
- BR-06: display name on comments (inferred from US-15).
- Exceptions 2a, 4b, 8b and 8c, including keeping the written text after a failure.

---

# UC-03: Report an Offensive Comment

**2. Related user story:** US-17: As a reader, I want to report an offensive comment, so that the discussion stays respectful.

**Affinity group:** Critical Expression, Content Creation, and Community Moderation

**3. Scope and level:** Artiminium platform; user goal.

**4. Primary actor:** Reader (including Persona 1).

**5. Secondary actors:** Moderator, who receives the reported comment in the moderator queue. The moderator's review decision happens outside this use case.

**6. Description:** While reading an article's comments, the reader finds an offensive comment and selects "Report". The reader chooses a reason from a fixed list and submits the report. The system records it, places the comment in the moderator queue and confirms this to the reader. A new report is stored, while the comment itself stays unchanged until a moderator acts.

**7. Stakeholders and interests:**

| Stakeholder | Interest |
|---|---|
| Reader | Keep the discussion respectful with a simple action |
| Moderator | Receive clear reports with a reason and no duplicates |
| Comment author | Not have a comment removed without review |
| Artists and institutions | Be protected from offensive content |

**8. Trigger:** The reader sees a published comment they consider offensive.

**9. Preconditions:**
- The article has at least one published comment.
- The reader has a device with an internet connection.

**10. Postconditions:**
- **Success guarantee:** The report is stored with its reason and reporting account, the comment is in the moderator queue, and the reader has seen a confirmation.
- **Minimal guarantee:** No duplicate report is created for the same account and comment, and the comment is not changed.

**11. Main flow:**

| Actor | System |
|---|---|
| 1. The reader opens an article. | 2. The system displays its published comments, each with a "Report" action. |
| 3. The reader selects "Report" on a comment. | 4. The system confirms the reader is signed in and has not reported this comment, then displays the list of reasons. |
| 5. The reader selects a reason. | 6. The system marks the selected reason. |
| 7. The reader submits the report. | 8. The system records the report, places the comment in the moderator queue and displays a confirmation. |
| | 9. The use case ends. |

**12. Alternative flows:**

- **4a. The reader is not signed in.**
  1. The system asks the reader to sign in.
  2. If the reader signs in or creates an account (US-15), the system returns to the same article and the flow continues at step 3.
  3. If the reader declines, the use case ends without success.
- **4b. The reader has already reported this comment.**
  1. The system says the comment was already reported by this account and creates no new report.
  2. The use case ends.
- **7a. No reason is selected.**
  1. The system asks the reader to choose a reason.
  2. The flow returns to step 5.
- **8a. The comment was removed after the page opened.**
  1. The system says the comment is no longer available and creates no report.
  2. The use case ends.

**13. Exceptions:**

- **2a. The article or comments cannot be loaded.**
  1. The system shows an error and a "Try again" action.
  2. If the reader retries, the flow returns to step 2.
  3. Otherwise, the use case ends without success.
- **4c. Sign-in fails.**
  1. The system shows an error and lets the reader try again.
  2. A successful retry continues at step 3.
  3. If the reader gives up, the use case ends without success.
- **8b. The report cannot be saved.**
  1. The system shows an error with a "Try again" action and records nothing.
  2. If the reader retries, the flow returns to step 7.
  3. Otherwise, the use case ends without success.

**14. At any step:**

- **\*a. The reader cancels or leaves before step 8 completes.** No report is created, and the use case ends without success.

**15. Business rules:**

- **BR-01:** Only signed-in users can submit a report.
- **BR-02:** Each report requires one reason from a fixed list. *Proposed list: offensive language, harassment, spam, off-topic.*
- **BR-03:** One account can report the same comment only once.
- **BR-04:** Only published comments can be reported.
- **BR-05:** A reported comment stays visible until a moderator removes it.

**Added beyond US-17 (keep or remove):**
- BR-01: sign-in required (inferred from "one account").
- BR-02: the proposed list of reasons.
- BR-05: reporting does not hide a comment automatically.
- Flow 8a and exceptions 2a, 4c and 8b.

---

# UC-04: Download the Event Guide

**2. Related user story:** US-14: As a parent, I want to download the event guide before we go, so that we can use it where the connection is poor.

**Affinity group:** Accessibility, On-Site Context, and Gallery Experience

**3. Scope and level:** Artiminium platform; user goal.

**4. Primary actor:** Parent (Persona 1).

**5. Secondary actors:** None. Institutions or curators provide guides before this use case starts, so they are stakeholders only.

**6. Description:** Before the visit, the parent opens the event page, where the guide's format, size and language are shown. The parent starts the download, and the system confirms when it finishes and offers to open the file. The parent can then use the guide at the venue, even with a poor connection. A copy is stored on the parent's device, and no platform data is changed.

**7. Stakeholders and interests:**

| Stakeholder | Interest |
|---|---|
| Parent | Have context available to explain the art during the visit |
| Family | Understand the exhibition better |
| Cultural institutions | Provide accurate context about their exhibitions |
| Curators | Have their content reach visitors |
| Artists | Have their work correctly explained and attributed |

**8. Trigger:** The parent is preparing for the visit and wants the guide available in advance.

**9. Preconditions:**
- The event page is available.
- The parent's device has an internet connection.

**10. Postconditions:**
- **Success guarantee:** The complete guide is stored on the parent's device and can be opened.
- **Minimal guarantee:** The system never reports a failed download as complete, and no platform data is changed.

**11. Main flow:**

| Actor | System |
|---|---|
| 1. The parent opens the event page. | 2. The system displays the event details and a download action stating the guide's format, size and language. |
| 3. The parent selects the download action. | 4. The system downloads the guide and displays a confirmation with an "Open" action. |
| 5. The parent selects "Open". | 6. The system opens the guide. |
| | 7. The use case ends. |

**12. Alternative flows:**

- **2a. The event has no guide.**
  1. The system does not display the download action.
  2. The use case ends without success.
- **5a. The parent does not open the guide now.**
  1. The parent dismisses the confirmation.
  2. The guide remains on the device, and the use case ends successfully.

**13. Exceptions:**

- **2b. The event page cannot be loaded.**
  1. The system shows an error and a "Try again" action.
  2. If the parent retries, the flow returns to step 2.
  3. Otherwise, the use case ends without success.
- **4a. The download fails.**
  1. The system shows an error and a "Retry" action.
  2. If the parent retries, the flow returns to step 4.
  3. Otherwise, the use case ends without success.
- **4b. The device has insufficient storage.**
  1. The system says the guide could not be saved.
  2. After freeing space, the parent can return to step 3.
  3. Otherwise, the use case ends without success.
- **6a. The guide cannot be opened.**
  1. The system shows a message and offers to download it again.
  2. If the parent accepts, the flow returns to step 3.
  3. Otherwise, the use case ends without success.

**14. At any step:**

- **\*a. The parent cancels or leaves before step 4 completes.** The download is not confirmed, and the use case ends without success.

**15. Business rules:**

- **BR-01:** The download action states the guide's format, size and language.
- **BR-02:** If no guide exists, the download action is not displayed.
- **BR-03:** The confirmation appears only after the whole file has downloaded.
- **BR-04:** Downloading a guide does not require an account.

**Added beyond US-14 (keep or remove):**
- BR-04: no account required (inferred from US-15, "Browsing and reading never require an account").
- Flow 5a and exceptions 2b, 4b and 6a.
