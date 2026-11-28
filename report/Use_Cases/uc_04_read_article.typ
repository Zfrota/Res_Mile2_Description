#import "uc_helpers.typ": *
//Vou meter este para 4 porque é o menos importante dos 4
== UC-04: Read a Curated Article

#uc-info(
  [*Related user stories*], [US-20, US-21, US-25 (later releases under Variations)],
  [*Scope and Level*], [Artiminium (web platform).User goal.],
  [*Primary actor*], [Visitor, with or without an account (Personas 1 and 3)],
  [*Secondary actors*], [None. The article and its audio version are stored in Artiminium. The curator who wrote the article is a stakeholder only.],
  [*Description*], [From an event page, the visitor opens the curated article about the exhibition, written by a curator for non-specialists, with the approved sub-publications of other members below it. The visitor reads the article, or listen to it read aloud, and reads what others wrote. Persona 1 uses it to explain the exhibition to their children; Persona 3 listens instead of reading small text. No data is changed.],
  [*Stakeholders and interests*], [
    - *Visitor:* wants to understand the exhibition in plain words, so they can explain it to their children.
    - *Visitor with poor eyesight:* wants to listen to the article instead of reading small text.
    - *Curator:* wants the article to reach the visitors, with their name as author.
    - *Artist:* their work described accurately and correctly attributed.
    - *Members who wrote sub-publications:* want their approved critiques to be read.
  ],
  [*Trigger*], [The visitor wants to understand an exhibition before or after visiting it.],
  [*Preconditions*], [The event has a published curated article. No account is needed.],
  [*Postconditions*], [
    *Success guarantee:* the visitor has read or listened to the curated article and has seen any approved sub-publications about it.

    *Minimal guarantee:* no data is changed, and only approved sub-publications are shown.
  ],
)
/*
#uc-flow(
  [Main flow of UC-02, Read a Curated Article.],
  [*1.* The parent taps "About this exhibition" on the event page.],
  [*2.* The system opens the curated article with its title, author and text.],
  [*3.* The parent reads the article to the end.],
  [*4.* The system shows, below the article, the approved sub-publications about it, newest first.],
  [*5.* The parent reads the sub-publications.],
  [*6.* The system keeps the article open, with the option "Write a sub-publication". The use case ends (UC-03 may begin).],
) <tab:uc-02-flow>
*/

#uc-flow2(
  [UC-04 main flow.],
  actor: "Visitor",
  [1], [Asks to read the curated article of the event.], [Shows the article with its title, author and the option to listen to it (BR-20, BR-21, BR-22), and below it the approved sub-publications, newest first (BR-14).],
  [2], [Reads the article and the sub-publications.], [Keeps the article open, with the option to write a sub-publication (UC-02 may begin).],
  [3], [The use case ends.], [],
)<tab:uc-04-flow>

=== Alternative flows
/*
- *3a.* The parent prefers to listen (US-21): they tap "Listen to article". The system plays the article aloud and shows play, pause and how far it has played. When the audio ends, continues at step 4.
- *3b.* The parent pauses the audio: the system stops it and keeps the position, so it continues from there when the parent taps play. Returns to step 3a.
- *4a.* There are no approved sub-publications yet: the system shows "No sub-publications yet". The use case ends.
*/
- *1a.* There are no approved sub-publications yet: the system shows "No sub-publications yet" below the article; continues at step 2.
- *2a.* The visitor prefers to listen (US-21): asks to listen to the article; the system reads it aloud, showing play, pause and how far it has played (BR-22). When the audio ends, continues at step 2 with the sub-publications.
- *2b.* The visitor wants to add their own critique: "Submit a Sub-publication" (UC-02) begins; this use case ends.


=== Exceptions
/*
- *2a.* The article cannot be loaded: the system shows an error message with a "Try again" button. If the parent tries again, returns to step 1; otherwise the use case ends without success.
- *3c.* The audio cannot be played: the system shows "Audio not available, you can read the article below". Returns to step 3.
*/
- *1b.* The article cannot be loaded (e.g. no connection): the system shows an error with "Try again". The visitor retries and the flow returns to step 1, or leaves and the use case ends without success.
- *1c.* The article was unpublished after the event page was opened: the system shows "This article is no longer available" and returns to the event page; the use case ends without success.
- *2c.* The audio cannot be played: the system shows "Audio not available, you can read the article"; continues at step 2.


=== Extension at any step
- *\*a.* At any step, the visitor closes the article or goes elsewhere: any audio stops and the use case ends. No data is changed.

=== Business rules
/* Continuar a numeracao dos anteriores
- *BR-01:* The "About this exhibition" option is only shown when the event has a published curated article.
- *BR-02:* A curated article is written by a curator for non-specialists and always shows its title and author.
- *BR-03:* Every curated article can be listened to, with play, pause and progress.
- *BR-04:* Only sub-publications with the status "Approved" are shown under the article, newest first.
- *BR-05:* Reading or listening to an article does not need an account.
*/
- *BR-20.* The option to read the curated article appears on an event page only when the event has a published curated article.
- *BR-21.* A curated article always shows its title and the curator who wrote it.
- *BR-22.* Every curated article can be listened to, with play, pause and progress.
- *BR-14* (from UC-02) applies: approved sub-publications are listed under their article, newest first.

=== Variations (later releases)

- *Step 1:* larger text size for every screen (US-22, Release 2).
- *Step 1:* a section about the artist, with name, dates and a short biography (US-23, Release 2).
