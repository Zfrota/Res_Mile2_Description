@UC-01
Feature: Choose a family event for the weekend
  Use case UC-01. User stories US-01, US-02, US-03, US-08, US-09, US-10, US-11, US-15.

  As a parent planning a family outing,
  I want to find and check an event for this weekend,
  so that my family can go to something suitable without checking several websites.

  Background:
    Given today is Wednesday 2026-12-02
    And these events are published:
      | title                    | venue                  | date       | start | kids | ticket link                      |
      | Colours for Little Hands | Convento São Francisco | 2026-12-05 | 10:30 | yes  | https://tickets.example/colours  |
      | Late Night Jazz          | Salão Brazil           | 2026-12-05 | 22:00 | no   | https://tickets.example/jazz     |
      | Puppets in the Park      | Jardim Botânico        | 2026-12-06 | 15:00 | yes  | https://tickets.example/puppets  |
      | Ceramics of Coimbra      | Museu Machado de Castro | 2026-12-09 | 10:00 | yes | https://tickets.example/ceramics |

  @main
  Scenario: The parent finds a weekend event for children and opens the ticket site (main flow, steps 1-14)
    Given "Colours for Little Hands" has these prices:
      | ticket type | price | covers                |
      | Adult       | 8.00  | 1 adult               |
      | Child       | 4.00  | 1 child up to 12      |
      | Family      | 18.00 | 2 adults and 2 children |
    And "Colours for Little Hands" has these accessibility conditions:
      | condition          | available |
      | stairs             | no        |
      | lift               | yes       |
      | seating            | yes       |
      | accessible toilets | yes       |
    When the parent opens the events list
    Then the events are listed in this order: "Colours for Little Hands, Late Night Jazz, Puppets in the Park, Ceramics of Coimbra"
    When the parent selects the filters "This weekend"
    Then only these events are listed: "Colours for Little Hands, Late Night Jazz, Puppets in the Park"
    When the parent selects the filters "This weekend, Kids"
    Then only these events are listed: "Colours for Little Hands, Puppets in the Park"
    When the parent opens "Colours for Little Hands"
    Then the date, time, venue, minimum age and description are shown before the prices
    And the prices are shown as:
      | price                                          |
      | Adult: 8,00 € (1 adult)                        |
      | Child: 4,00 € (1 child up to 12)               |
      | Family: 18,00 € (2 adults and 2 children)      |
    And the accessibility conditions are shown as:
      | condition          | shown |
      | stairs             | no    |
      | lift               | yes   |
      | seating            | yes   |
      | accessible toilets | yes   |
    When the parent taps "Buy tickets (opens ticket site)"
    Then the ticket site "https://tickets.example/colours" opens in a new page
    And the event page stays open

  @business-rule
  Scenario Outline: "This weekend" depends on the current day (BR-02)
    Given today is <today>
    When the parent selects the filters "This weekend"
    Then only these events are listed: "<listed>"

    Examples:
      | today                | listed                                                         |
      | Wednesday 2026-12-02 | Colours for Little Hands, Late Night Jazz, Puppets in the Park |
      | Saturday 2026-12-05  | Colours for Little Hands, Late Night Jazz, Puppets in the Park |
      | Sunday 2026-12-06    | Puppets in the Park                                            |

  @alternative
  Scenario Outline: An event without a ticket link shows a message instead of the ticket button (alternatives 13b and 13c)
    Given "<event>" is <kind>
    When the parent opens "<event>"
    Then the page shows "<message>" instead of the ticket button

    Examples:
      | event               | kind                  | message                        |
      | Puppets in the Park | free                  | Free entry, no ticket needed   |
      | Ceramics of Coimbra | without a ticket link | Tickets available at the venue |

  @exception
  Scenario: No event matches both filters (exception 6a)
    Given no event this weekend is marked suitable for children
    When the parent selects the filters "This weekend, Kids"
    Then the message "No events found" is shown
    And a "Clear filters" button is shown
    When the parent taps "Clear filters"
    Then the events are listed in this order: "Colours for Little Hands, Late Night Jazz, Puppets in the Park, Ceramics of Coimbra"

  @exception
  Scenario: There are no upcoming events (exception 2a)
    Given today is Thursday 2026-12-10
    When the parent opens the events list
    Then the message "No events found" is shown

  @exception
  Scenario: The chosen event is no longer available (exception 8a)
    Given "Late Night Jazz" was removed by a curator
    When the parent opens "Late Night Jazz"
    Then the message "This event is no longer available" is shown

  @exception
  Scenario: Missing prices and accessibility are never left blank (exceptions 10a and 12a)
    Given "Puppets in the Park" has no prices and no accessibility conditions recorded
    When the parent opens "Puppets in the Park"
    Then the prices are shown as:
      | price                                      |
      | Prices not available, check with the venue |
    And every accessibility condition is shown as "unknown"
