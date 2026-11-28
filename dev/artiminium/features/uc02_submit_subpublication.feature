@UC-02
Feature: UC-02 Submit a Sub-publication
  User stories: US-26 (main), US-24, US-25, US-27.

  US-26: As a registered user, I want to submit a sub-publication under a curated
  article, so that I can contribute my own critique.

  Background:
    Given today is Wednesday 2026-12-02
    And these events are published:
      | title               | venue                   | starts     | ends       | time  | suitable for children | adult price |
      | Ceramics of Coimbra | Museu Machado de Castro | 2026-12-09 | 2027-01-31 | 10:00 | yes                   | 5.00        |
    And "Ceramics of Coimbra" has the curated article "Clay That Tells Stories" by "Ana Ribeiro"
    And "ana@artiminium.pt" is a curator

  @main
  Scenario: A signed-in member submits a sub-publication (steps 1-3, BR-11, BR-12, BR-13)
    Given "rita@mail.pt" is a signed-in member
    When the member asks to write a sub-publication under "Clay That Tells Stories"
    Then the member is told "Sub-publications appear after a curator reviews them"
    When the member submits the critique "The glaze recalls the azulejos of the old town."
    Then the sub-publication by "rita@mail.pt" is "Pending review"
    And the member is told "Your sub-publication will appear after review"
    And the sub-publication by "rita@mail.pt" is in the review queue
    And the sub-publications shown under the article are: "No sub-publications yet"
    And the domain event "SubPublicationSubmitted" is recorded

  @main
  Scenario: The member follows the status of their sub-publications (step 4, BR-15)
    Given these sub-publications were submitted under "Clay That Tells Stories":
      | author       | critique                             | submitted        | status         |
      | rita@mail.pt | The glaze recalls the azulejos.      | 2026-11-28 10:00 | Approved       |
      | rita@mail.pt | Too many pieces in one room.         | 2026-12-01 17:00 | Pending review |
    And "rita@mail.pt" is a signed-in member
    When the member opens "My sub-publications"
    Then the member sees:
      | critique                        | status         |
      | The glaze recalls the azulejos. | Approved       |
      | Too many pieces in one room.    | Pending review |

  @alternative
  Scenario: A visitor who is not signed in creates an account first (alternative 2a, US-24)
    Given the visitor is not signed in
    When the visitor asks to write a sub-publication under "Clay That Tells Stories"
    Then the message "Sign in or create an account to write a sub-publication" is shown
    When the visitor creates an account with the email "joao@mail.pt" and a password
    And the member submits the critique "You can feel the hands of the potters."
    Then the sub-publication by "joao@mail.pt" is "Pending review"

  @exception
  Scenario: A sub-publication with an empty text is not stored (exception 3b, BR-12)
    Given "rita@mail.pt" is a signed-in member
    When the member asks to write a sub-publication under "Clay That Tells Stories"
    And the member submits the critique ""
    Then the message "The text is required" is shown
    And no sub-publication is stored
