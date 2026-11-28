@UC-03
Feature: Submit a sub-publication
  Use case UC-03. User stories US-24, US-26, US-27.

  As a registered user,
  I want to submit a sub-publication under a curated article,
  so that I can contribute my own critique.

  Background:
    Given today is Wednesday 2026-12-02
    And these events are published:
      | title               | venue                   | date       | start | kids | ticket link                      |
      | Ceramics of Coimbra | Museu Machado de Castro | 2026-12-09 | 10:00 | yes  | https://tickets.example/ceramics |
    And "Ceramics of Coimbra" has the curated article "Clay That Tells Stories" by "Ana Ribeiro"
    And "ana@artiminium.pt" is a curator

  @main
  Scenario: A signed-in member submits a sub-publication and follows its status (main flow, steps 1-6)
    Given "rita@mail.pt" is a signed-in member
    When the member opens the sub-publication form under "Clay That Tells Stories"
    Then the member is told "Your sub-publication will appear after a curator reviews it"
    When the member submits the title "The blue glaze" and the text "The glaze recalls the azulejos of the old town."
    Then the sub-publication "The blue glaze" has the status "Pending review"
    And "The blue glaze" is in the curators' review queue
    And the sub-publications shown under the article are: "No sub-publications yet"
    When the member opens "My sub-publications"
    Then the member sees "The blue glaze" with the status "Pending review"

  @alternative
  Scenario: A visitor without an account is asked to sign in and creates one (alternative 2a)
    Given the visitor is not signed in
    When the visitor opens the sub-publication form under "Clay That Tells Stories"
    Then the visitor is asked to sign in or create an account
    When the visitor creates an account with the email "joao@mail.pt" and a password
    And the visitor submits the title "Hands of the potters" and the text "You can feel the work in every piece."
    Then the sub-publication "Hands of the potters" has the status "Pending review"

  @exception
  Scenario Outline: A sub-publication with an empty field is not submitted (exception 4a)
    Given "rita@mail.pt" is a signed-in member
    When the member submits the title "<title>" and the text "<text>"
    Then the message "<message>" is shown
    And no sub-publication is saved

    Examples:
      | title          | text                       | message               |
      |                | The glaze recalls azulejos | The title is required |
      | The blue glaze |                            | The text is required  |

  @exception
  Scenario: An account cannot be created with an invalid email (US-24)
    Given the visitor is not signed in
    When the visitor creates an account with the email "joao.mail.pt" and a password
    Then the message "A valid email and password are required" is shown
