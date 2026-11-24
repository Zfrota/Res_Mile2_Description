@UC-02
Feature: Read a curated article
  Use case UC-02. User stories US-20, US-21, US-25.

  As a parent without an art background,
  I want to read a curated article written for non-specialists,
  so that I can explain the exhibition to my kids.

  Background:
    Given today is Wednesday 2026-12-02
    And these events are published:
      | title               | venue                   | date       | start | kids | ticket link                      |
      | Ceramics of Coimbra | Museu Machado de Castro | 2026-12-09 | 10:00 | yes  | https://tickets.example/ceramics |
      | Late Night Jazz     | Salão Brazil            | 2026-12-05 | 22:00 | no   | https://tickets.example/jazz     |
    And "Ceramics of Coimbra" has the curated article "Clay That Tells Stories" by "Ana Ribeiro"
    And these sub-publications were submitted under "Clay That Tells Stories":
      | title                | author       | submitted        | status         |
      | The blue glaze       | rita@mail.pt | 2026-11-20 10:00 | Approved       |
      | Hands of the potters | joao@mail.pt | 2026-11-22 18:30 | Approved       |
      | Not worth a visit    | rui@mail.pt  | 2026-11-23 09:00 | Pending review |

  @main
  Scenario: The parent reads the article and the approved sub-publications (main flow, steps 1-6)
    When the parent opens "Ceramics of Coimbra"
    Then the option "About this exhibition" is shown
    When the parent taps "About this exhibition"
    Then the article "Clay That Tells Stories" by "Ana Ribeiro" is shown
    And the sub-publications shown under the article are: "Hands of the potters, The blue glaze"
    And the option "Write a sub-publication" is shown under the article

  @alternative
  Scenario: The parent listens to the article and pauses it (alternatives 3a and 3b)
    When the parent taps "About this exhibition"
    And the parent taps "Listen to article"
    Then the article is playing
    When the audio has played 95 seconds and the parent pauses it
    Then the article is paused at 95 seconds
    When the parent taps play
    Then the article is playing from 95 seconds

  @alternative
  Scenario: No sub-publication has been approved yet (alternative 4a)
    Given every sub-publication under "Clay That Tells Stories" is still "Pending review"
    When the parent taps "About this exhibition"
    Then the sub-publications shown under the article are: "No sub-publications yet"

  @business-rule
  Scenario: An event without a curated article does not offer one (BR-01)
    When the parent opens "Late Night Jazz"
    Then the option "About this exhibition" is not shown

  @exception
  Scenario: The audio cannot be played (exception 3c)
    Given the audio of "Clay That Tells Stories" is not available
    When the parent taps "About this exhibition"
    And the parent taps "Listen to article"
    Then the message "Audio not available, you can read the article below" is shown
    And the article "Clay That Tells Stories" by "Ana Ribeiro" is shown
