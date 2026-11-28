@UC-03
Feature: UC-03 Review a Sub-publication
  User stories: US-34, US-35, US-36.

  US-35: As a curator, I want to approve a sub-publication, so that it becomes
  visible under its article.

  Background:
    Given today is Wednesday 2026-12-02
    And these events are published:
      | title               | venue                   | starts     | ends       | time  | suitable for children | adult price |
      | Ceramics of Coimbra | Museu Machado de Castro | 2026-12-09 | 2027-01-31 | 10:00 | yes                   | 5.00        |
    And "Ceramics of Coimbra" has the curated article "Clay That Tells Stories" by "Ana Ribeiro"
    And "ana@artiminium.pt" is a curator
    And these sub-publications were submitted under "Clay That Tells Stories":
      | author       | critique                               | submitted        | status         |
      | joao@mail.pt | You can feel the hands of the potters. | 2026-12-01 18:30 | Pending review |
      | rita@mail.pt | The glaze recalls the azulejos.        | 2026-11-30 10:00 | Pending review |

  @main
  Scenario: The curator approves the oldest sub-publication (steps 1-4, BR-14, BR-15, BR-16)
    When the curator "ana@artiminium.pt" opens the review queue
    Then the queue lists the sub-publications by: "rita@mail.pt, joao@mail.pt"
    When the curator approves the sub-publication by "rita@mail.pt" at 2026-12-02 09:15
    Then the sub-publication by "rita@mail.pt" is "Approved"
    And it records the reviewer "ana@artiminium.pt" and the time 2026-12-02 09:15
    And the sub-publications shown under the article are: "The glaze recalls the azulejos."
    And "rita@mail.pt" sees it as "Approved" in "My sub-publications"
    And the queue lists the sub-publications by: "joao@mail.pt"
    And the domain event "SubPublicationApproved" is recorded

  @alternative
  Scenario: The curator rejects a sub-publication with a reason (alternative 3a, BR-17)
    When the curator "ana@artiminium.pt" rejects the sub-publication by "joao@mail.pt" with the reason "It is about another exhibition"
    Then the sub-publication by "joao@mail.pt" is "Rejected"
    And "joao@mail.pt" sees the reason "It is about another exhibition"
    And the sub-publications shown under the article are: "No sub-publications yet"
    And the domain event "SubPublicationRejected" is recorded

  @exception
  Scenario: A rejection without a reason is not accepted (exception 3b, BR-17)
    When the curator "ana@artiminium.pt" rejects the sub-publication by "joao@mail.pt" with the reason ""
    Then the message "Write the reason for the rejection" is shown
    And the sub-publication by "joao@mail.pt" is "Pending review"

  @exception
  Scenario: Another curator has already decided (exception 3c, BR-18)
    Given "pedro@artiminium.pt" is a curator
    And the curator "pedro@artiminium.pt" has approved the sub-publication by "rita@mail.pt"
    When the curator "ana@artiminium.pt" rejects the sub-publication by "rita@mail.pt" with the reason "Too short"
    Then the message "Already reviewed" is shown
    And the sub-publication by "rita@mail.pt" is "Approved"

  @exception
  Scenario: The review queue is empty (exception 1a)
    Given every sub-publication has already been reviewed
    When the curator "ana@artiminium.pt" opens the review queue
    Then the message "No sub-publications waiting for review" is shown

  @business-rule
  Scenario: A member who is not a curator cannot approve (BR-19)
    Given "rita@mail.pt" is a signed-in member
    When "rita@mail.pt" tries to approve the sub-publication by "joao@mail.pt"
    Then the message "Only curators can review sub-publications" is shown
    And the sub-publication by "joao@mail.pt" is "Pending review"
