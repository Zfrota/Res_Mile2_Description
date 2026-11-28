#import "uc_helpers.typ": *

== UC-03: Review a Sub-publication

#uc-info(
  [*Related user stories*], [US-34, US-35, US-36 (later releases under Variations)],
  [*Scope and Level*], [Artiminium (web platform). User goal.],
  [*Primary actor*], [Curator: a member of the Artiminium team who reviews community content.],
  [*Secondary actors*], [None in the MVP. The author of the sub-publication is a stakeholder: they are told the result, but do not take part in the review.],
  [*Description*], [The curator opens the review queue, where pending sub-publications are listed oldest first, and selects the first one. After reading it next to the curated article it belongs to, the curator approves it, and Artiminium lists it under the article and tells the author. If the curator rejects it instead, they must give a reason, which the author can read. Data is changed: the status of the sub-publication moves from "Pending review" to "Approved" or "Rejected", and the sub-publication leaves the queue..],
  [*Stakeholders and interests*], [
    - *Curator:* wants a clear queue that shows who has waited the longest, and a quick way to decide, so the workload stays sustainable.
    - *Author:* wants a fast and fair decision and, if rejected, the reason.
    - *Readers:* want only critiques that respect the community rules.
    - *Artiminium team:* wants fast moderation without losing quality.
  ],
  [*Trigger*], [The curator starts a review session.],
  [*Preconditions*], [The curator is signed in with a curator account. At least one sub-publication has the status "Pending review".],
  [*Postconditions*], [
    *Success guarantee:* the sub-publication is "Approved" and listed under its article, or "Rejected" with a reason visible to its author; in both cases it leaves the queue.

    *Minimal guarantee:* a sub-publication is never shown to readers without being approved, and a sub-publication that was not decided stays in the queue with the status "Pending review".
  ],
)

/*
#uc-flow(
  [Main flow of UC-04, Review a Sub-publication.],
  [*1.* The curator opens the review queue.],
  [*2.* The system lists the pending sub-publications by submission time, oldest first.],
  [*3.* The curator selects the first sub-publication.],
  [*4.* The system shows the sub-publication next to the curated article it belongs to.],
  [*5.* The curator approves it.],
  [*6.* The system changes its status to "Approved", lists it under the article and tells the author.],
  [*7.* The system removes it from the queue and shows the next pending sub-publication. The use case ends.],
) <tab:uc-04-flow>
Step 7 has no actor action because it follows directly from step 6; the curator can start a new review from step 3.
*/
#uc-flow2(
  [UC-03 main flow.],
  actor: "Curator",
  [1], [Opens the review queue.], [Lists the pending sub-publications by submission time, oldest first (BR-16).],
  [2], [Selects the oldest sub-publication.], [Shows its text, author and submission time next to the curated article it belongs to.],
  [3], [Approves it.], [Sets the status to Approved, records the curator and time, lists it under the article (BR-14) and removes it from the queue; the author sees the new status in "My sub-publications" (BR-15).],
  [4], [Returns to the queue.], [Shows the remaining pending sub-publications.],
  [5], [The use case ends.], [],
) <tab:uc-03-flow>

=== Alternative flows
/*
- *2a.* The queue also shows how long each sub-publication has waited (US-38, Release 2). Continues at step 3.
- *5a.* The curator rejects the sub-publication: the system asks for a reason. The curator writes it and confirms; the system changes the status to "Rejected" and shows the reason to the author (US-36). Continues at step 7.
*/
- *3a.* The sub-publication breaks the community rules: the curator rejects it; the system asks for a reason; the curator writes it and confirms; the system sets the status to Rejected, records the reason, curator and time, and shows the reason to the author (BR-17); continues at step 4.
- *4a.* The curator reviews the next sub-publication: returns to step 2.

=== Exceptions
/*
- *2b.* The queue is empty: the system shows "No sub-publications waiting for review". The use case ends.
- *5b.* The curator tries to reject without a reason: the system does not accept it and asks for the reason. Returns to step 5.
- *6a.* Another curator has already decided on the same sub-publication: the system shows "Already reviewed" with the existing decision and does not change it. Returns to step 2.
*/
- *1a.* The queue is empty: the system shows "No sub-publications waiting for review"; the use case ends.
- *3b.* The curator tries to reject without a reason: the system does not accept it and asks for the reason (BR-17); returns to 3a.
- *3c.* Another curator already decided on the same sub-publication: the system shows "Already reviewed" with the existing decision and does not change it (BR-18); returns to step 1.
- *3d.* The decision cannot be saved (e.g. no connection): the sub-publication stays Pending review and the system shows "Could not save. Try again." The curator retries and the flow returns to step 3, or leaves and the use case ends without success.


=== Extension at any step
- *\*a.* At any step before the decision, the curator leaves the queue: the sub-publication keeps the status "Pending review" and stays in the queue. The use case ends without success.


=== Business rules
/*
- *BR-01:* Only curators can approve or reject sub-publications.
- *BR-02:* The queue lists pending sub-publications by submission time, oldest first.
- *BR-03:* A rejection is only accepted with a reason, and the reason is shown to the author.
- *BR-04:* Each sub-publication is decided once; the first decision recorded is the one that counts.
- *BR-05:* Only sub-publications with the status "Approved" are shown to readers.
*/

//Continua a numeracao apos ao UC-01 --> temos de ter atencao para se adicionarmos no uc-01 temos de alterar depois em todos e tabmem nao podemos repetir br entre diferentes uc
- *BR-16.* The review queue lists pending sub-publications by submission time, oldest first.
- *BR-17.* A rejection is only accepted with a reason, and the reason is shown to the author.
- *BR-18.* Each sub-publication is decided once; the first decision recorded is the one that counts.
- *BR-19.* Only users with the curator role can approve or reject sub-publications.

=== Variations (later releases)

- *Step 1:* the queue shows how long each sub-publication has waited (US-38, Release 2).
- *Step 3:* a push notification tells the author of the approval (US-28, Release 2).
- *Step 1:* reports of offensive sub-publications enter the same queue (US-30, Release 2).
