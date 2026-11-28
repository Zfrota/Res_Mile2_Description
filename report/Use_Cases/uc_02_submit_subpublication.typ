#import "uc_helpers.typ": *

== UC-02: Submit a Sub-publication

#uc-info(
  [*Related user stories*], [US-26 (main), US-24, US-25, US-27 (later releases under Variations)],
  [*Scope and Level*], [Artiminium (web platform).User goal.],
  [*Primary actor*], [Member: a signed-in user (Persona 2).],
  [*Secondary actors*], [None. The curators act later, in UC-03.],
  [*Description*], [After visiting an exhibition, the member opens its curated article and writes a sub-publication with their own critique.  Artiminium checks the text, saves it as "Pending review", links it to the article and to its author, adds it to the curators' review queue and tells the member it will appear after review. The member can follow its status in "My sub-publications". Data is changed: a new sub-publication is stored, but readers cannot see it until a curator approves it (UC-03).],
  [*Stakeholders and interests*], [
    - *Member:* wants to publish their critique quickly and to know at every moment whether it is pending, approved or rejected, so as not to lose the enthusiasm to share.
    - *Curators:* want every submission to arrive complete and linked to the right article, in a queue they can work through in order.
    - *Readers of the article:* want only reviewed critiques to be shown, without the noise and aggression of social networks.
    - *Artist:* correct attribution and no offensive content about their work.
  ],
  [*Trigger*], [The member wants to share their critical view of an exhibition they visited.],
  [*Preconditions*], [The exhibition has a published curated article. (Signing in is part of step 2.)],
  [*Postconditions*], [
    *Success guarantee:* the sub-publication is stored as "Pending review", linked to its article and author, is in the curators' review queue and appears in the member's "My sub-publications" with that status.

    *Minimal guarantee:* the member's text is never lost once submitted, and no sub-publication is visible to readers before a curator approves it.
  ],
)

/*
#uc-flow(
  [Main flow of UC-03, Submit a Sub-publication.],
  [*1.* The member opens the curated article and taps "Write a sub-publication".],
  [*2.* The system checks that the member is signed in and opens the form, with the note "Your sub-publication will appear after a curator reviews it".],
  [*3.* The member writes a title and the text and taps "Submit".],
  [*4.* The system saves the sub-publication with the status "Pending review", adds it to the review queue and tells the member it will appear after review.],
  [*5.* The member opens "My sub-publications".],
  [*6.* The system lists the member's sub-publications, each with its status (Pending review, Approved or Rejected). The use case ends.],
) <tab:uc-03-flow>
*/
#uc-flow2(
  [UC-02 main flow.],
  actor: "Member",
  [1], [Opens the curated article of the exhibition.], [Shows the article, its approved sub-publications newest first (BR-14) and the option to write one.],
  [2], [Asks to write a sub-publication.], [Confirms the member is signed in (BR-11, "Sign in" is included) and opens the editor, stating that sub-publications appear after a curator reviews them.],
  [3], [Writes the critique and submits it.], [Checks the text is not empty (BR-12), saves the sub-publication as Pending review (BR-13), adds it to the review queue and shows "Your sub-publication will appear after review".],
  [4], [Opens "My sub-publications".], [Lists the member's sub-publications, each with its status (BR-15).],
  [5], [The use case ends.], [],
) <tab:uc-02-flow>

=== Alternative flows
/*
- *2a.* The member is not signed in: the system asks them to sign in or to create an account with their email (US-24). After signing in, returns to step 2.
- *5a.* The member does not check the status: when the sub-publication is approved, the system sends a notification that opens it directly (US-28, Release 2). The use case ends.
*/
- *2a.* The member is not signed in: "Sign in" begins; if they have no account, "Create an account" extends it (US-24). After signing in, returns to step 2.
- *3a.* The member gives up writing: asks to cancel; the system asks whether to discard the text. If confirmed, returns to step 1 with nothing stored; otherwise returns to step 3.
- *4a.* The member does not check the status: the use case ends after step 3, with the success guarantee already met.


=== Exceptions
/*
- *4a.* The title or the text is empty: the system marks the empty field and keeps what was written. Returns to step 3.
- *4b.* The submission fails (for example, the connection is lost): the system keeps the text in the form and shows "Not sent. Try again". If the member tries again, returns to step 3; otherwise the use case ends without success.
*/
- *3b.* The text is empty: the system marks it and keeps the editor open; returns to step 3.
- *3c.* The sub-publication cannot be saved (e.g. no connection): the system keeps the text in the editor and shows "Not sent. Try again." The member retries and the flow returns to step 3, or leaves and the use case ends without success, with nothing stored.


=== Extension at any step
/*
- *\*a.* Before step 3, the member leaves the form: the system asks whether to discard the text. If the member confirms, nothing is saved and the use case ends without success; otherwise returns to step 3.
*/
- *\*a.* Before step 3 is completed, the member closes the page or goes elsewhere: nothing is stored; the use case ends without success.


=== Business rules
/*
- *BR-01:* Only signed-in members can submit a sub-publication.
- *BR-02:* Every sub-publication belongs to exactly one curated article and one author.
- *BR-03:* A new sub-publication always starts with the status "Pending review".
- *BR-04:* A sub-publication is visible only to its author and to curators until a curator approves it.
- *BR-05:* The status of a sub-publication is always one of "Pending review", "Approved" or "Rejected", and its author can always see it.
*/
//Continua a numeracao apos ao UC-01 --> temos de ter atencao para se adicionarmos no uc-01 temos de alterar depois em todos e tabmem nao podemos repetir br entre diferentes uc
- *BR-11.* Only signed-in members can submit a sub-publication.
- *BR-12.* A sub-publication has non-empty text and belongs to exactly one curated article and one author.
- *BR-13.* A new sub-publication always starts as Pending review and is visible only to its author and to curators until a curator approves it.
- *BR-14.* Approved sub-publications are listed under their article, newest first.
- *BR-15.* The status of a sub-publication is always one of Pending review, Approved or Rejected, and its author can always see it.


=== Variations (later releases)

- *After UC-03:* a push notification tells the author that the sub-publication was approved and opens it directly (US-28, Release 2).
- *Step 4:* the author shares an approved sub-publication on social media (US-29, Release 2).
