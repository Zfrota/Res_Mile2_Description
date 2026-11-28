@UC-04
Feature: Review a sub-publication
  Use case UC-04. User stories US-34, US-35, US-36.

  As a curator,
  I want to approve or reject the pending sub-publications, oldest first,
  so that only reviewed critiques are published and no author waits longer than necessary.

  Background:
    Given today is Wednesday 2026-12-02
    And these events are published:
      | title               | venue                   | date       | start | kids | ticket link                      |
      | Ceramics of Coimbra | Museu Machado de Castro | 2026-12-09 | 10:00 | yes  | https://tickets.example/ceramics |
    And "Ceramics of Coimbra" has the curated article "Clay That Tells Stories" by "Ana Ribeiro"
    And "ana@artiminium.pt" is a curator
    And these sub-publications were submitted under "Clay That Tells Stories":
      | title                | author       | submitted        | status         |
      | Hands of the potters | joao@mail.pt | 2026-12-01 18:30 | Pending review |
      | The blue glaze       | rita@mail.pt | 2026-11-30 10:00 | Pending review |

  @main
  Scenario: The curator approves the oldest sub-publication (main flow, steps 1-7)
    When the curator "ana@artiminium.pt" opens the review queue
    Then the queue lists: "The blue glaze, Hands of the potters"
    When the curator approves "The blue glaze"
    Then the sub-publication "The blue glaze" has the status "Approved"
    And the sub-publications shown under the article are: "The blue glaze"
    And "rita@mail.pt" is notified "Your sub-publication has been approved and is now live!"
    And the queue lists: "Hands of the potters"

  @alternative
  Scenario: The curator rejects a sub-publication with a reason (alternative 5a)
    When the curator "ana@artiminium.pt" rejects "Hands of the potters" with the reason "It is about another exhibition"
    Then the sub-publication "Hands of the potters" has the status "Rejected"
    And "joao@mail.pt" sees "Hands of the potters" rejected with the reason "It is about another exhibition"
    And the sub-publications shown under the article are: "No sub-publications yet"

  @exception
  Scenario: A rejection without a reason is not accepted (exception 5b)
    When the curator "ana@artiminium.pt" rejects "Hands of the potters" with the reason ""
    Then the message "Write the reason for the rejection" is shown
    And the sub-publication "Hands of the potters" has the status "Pending review"
    And the queue lists: "The blue glaze, Hands of the potters"

  @exception
  Scenario: Another curator has already decided (exception 6a)
    Given "pedro@artiminium.pt" is a curator
    And the curator "pedro@artiminium.pt" has approved "The blue glaze"
    When the curator "ana@artiminium.pt" rejects "The blue glaze" with the reason "Too short"
    Then the message "Already reviewed" is shown
    And the sub-publication "The blue glaze" has the status "Approved"

  @exception
  Scenario: The review queue is empty (exception 2b)
    Given every sub-publication has already been reviewed
    When the curator "ana@artiminium.pt" opens the review queue
    Then the message "No sub-publications waiting for review" is shown

  @business-rule
  Scenario: A member who is not a curator cannot approve (BR-01)
    Given "rita@mail.pt" is a signed-in member
    When "rita@mail.pt" tries to approve "Hands of the potters"
    Then the message "Only curators can review sub-publications" is shown
    And the sub-publication "Hands of the potters" has the status "Pending review"
