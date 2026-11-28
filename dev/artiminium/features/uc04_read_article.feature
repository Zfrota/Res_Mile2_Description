@UC-04
Feature: UC-04 Read a Curated Article
  User stories: US-20, US-21, US-25.

  US-20: As a parent without an art background, I want to read a curated article
  linked from the event page, written for non-specialists, so that I can explain
  the exhibition to my kids.

  Background:
    Given today is Wednesday 2026-12-02
    And these events are published:
      | title               | venue                   | starts     | ends       | time  | suitable for children | adult price |
      | Ceramics of Coimbra | Museu Machado de Castro | 2026-12-09 | 2027-01-31 | 10:00 | yes                   | 5.00        |
      | Late Night Jazz     | Salão Brazil            | 2026-12-05 | 2026-12-05 | 22:00 | no                    | 12.00       |
    And "Ceramics of Coimbra" has the curated article "Clay That Tells Stories" by "Ana Ribeiro"
    And these sub-publications were submitted under "Clay That Tells Stories":
      | author       | critique                               | submitted        | status         |
      | rita@mail.pt | The glaze recalls the azulejos.        | 2026-11-20 10:00 | Approved       |
      | joao@mail.pt | You can feel the hands of the potters. | 2026-11-22 18:30 | Approved       |
      | rui@mail.pt  | Not worth a visit.                     | 2026-11-23 09:00 | Pending review |

  @main
  Scenario: The visitor reads the article and the approved sub-publications (steps 1-2, BR-14, BR-21, BR-22)
    When the visitor selects "Ceramics of Coimbra"
    And the visitor asks to read the curated article
    Then the article "Clay That Tells Stories" by the curator "Ana Ribeiro" is shown
    And the visitor can listen to the article
    And the sub-publications shown under the article are: "You can feel the hands of the potters., The glaze recalls the azulejos."
    And the visitor can write a sub-publication

  @business-rule
  Scenario Outline: The article is offered only when the event has one (BR-20)
    When the visitor selects "<event>"
    Then the option to read the curated article is <offered>

    Examples:
      | event               | offered |
      | Ceramics of Coimbra | shown   |
      | Late Night Jazz     | hidden  |

  @alternative
  Scenario: No sub-publication has been approved yet (alternative 1a)
    Given every sub-publication under "Clay That Tells Stories" is still "Pending review"
    When the visitor selects "Ceramics of Coimbra"
    And the visitor asks to read the curated article
    Then the sub-publications shown under the article are: "No sub-publications yet"

  @alternative
  Scenario: The visitor listens to the article, pauses and resumes (alternative 2a, BR-22)
    When the visitor selects "Ceramics of Coimbra"
    And the visitor asks to listen to the article
    Then the article is being read aloud
    When the visitor pauses it after 95 seconds
    Then the article is paused at 95 seconds
    When the visitor resumes it
    Then the article is being read aloud from 95 seconds

  @exception
  Scenario: The article was unpublished after the event page was opened (exception 1c)
    When the visitor selects "Ceramics of Coimbra"
    And the curator unpublishes "Clay That Tells Stories"
    And the visitor asks to read the curated article
    Then the message "This article is no longer available" is shown

  @exception
  Scenario: The audio cannot be played (exception 2c)
    Given the audio of "Clay That Tells Stories" is not available
    When the visitor selects "Ceramics of Coimbra"
    And the visitor asks to listen to the article
    Then the message "Audio not available, you can read the article" is shown
