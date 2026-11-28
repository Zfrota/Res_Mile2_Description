@UC-01
Feature: UC-01 Choose an Event to Attend
  User stories: US-01, US-02, US-03, US-09, US-10, US-11.

  US-01: As a parent planning the weekend, I want to see upcoming cultural events
  in Coimbra listed by date, so that I don't have to check several venue websites.

  Background:
    Given today is Wednesday 2026-12-02
    And these events are published:
      | title                    | venue                      | starts     | ends       | time  | suitable for children | adult price |
      | Autumn Prints            | Círculo de Artes Plásticas | 2026-11-01 | 2026-11-30 | 10:00 | no                    | 3.00        |
      | Light and Stone          | Galeria Santa Clara        | 2026-11-20 | 2026-12-20 | 10:00 | no                    | 4.00        |
      | Colours for Little Hands | Convento São Francisco     | 2026-12-05 | 2026-12-05 | 10:30 | yes                   | 6.00        |
      | Late Night Jazz          | Salão Brazil               | 2026-12-05 | 2026-12-05 | 22:00 | no                    | 12.00       |
      | Puppets in the Park      | Jardim Botânico            | 2026-12-06 | 2026-12-06 | 15:00 | yes                   | 0.00        |
      | Ceramics of Coimbra      | Museu Machado de Castro    | 2026-12-09 | 2027-01-31 | 10:00 | yes                   | 5.00        |

  @main
  Scenario: The visitor sees the upcoming events ordered by date (step 1, BR-01, BR-02, BR-03)
    When the visitor asks to see the upcoming events
    Then the events are listed as:
      | title                    | venue                   | date       | lowest price |
      | Light and Stone          | Galeria Santa Clara     | 2026-11-20 | 4,00 €       |
      | Colours for Little Hands | Convento São Francisco  | 2026-12-05 | 6,00 €       |
      | Late Night Jazz          | Salão Brazil            | 2026-12-05 | 12,00 €      |
      | Puppets in the Park      | Jardim Botânico         | 2026-12-06 | Free         |
      | Ceramics of Coimbra      | Museu Machado de Castro | 2026-12-09 | 5,00 €       |

  @main
  Scenario: The visitor restricts the list to this weekend and to events suitable for children (step 2, BR-05, BR-06)
    When the visitor restricts the list to "This weekend, Suitable for children"
    Then only these events are listed: "Colours for Little Hands, Puppets in the Park"

  @main
  Scenario: The event page shows the practical information, then the prices, then the accessibility (step 3, BR-07, BR-08, BR-09)
    Given "Colours for Little Hands" has these prices:
      | ticket type | price | covers                  |
      | Adult       | 6.00  | 1 adult                 |
      | Child       | 3.00  | 1 child up to 12        |
      | Family      | 15.00 | 2 adults and 2 children |
    And the venue "Convento São Francisco" has these accessibility conditions:
      | condition          | available |
      | step-free access   | yes       |
      | lift               | yes       |
      | seating            | yes       |
      | accessible toilets | no        |
    When the visitor selects "Colours for Little Hands"
    Then the date, time, venue, minimum age and description are shown before the prices
    And the prices are shown as:
      | price                                      |
      | Adult: 6,00 € (1 adult)                    |
      | Child: 3,00 € (1 child up to 12)           |
      | Family: 15,00 € (2 adults and 2 children)  |
    And the accessibility conditions are shown as:
      | condition          | shown |
      | step-free access   | Yes   |
      | lift               | Yes   |
      | seating            | Yes   |
      | accessible toilets | No    |

  @business-rule
  Scenario Outline: "This weekend" depends on the current day (BR-04)
    Given today is <today>
    When the visitor restricts the list to "This weekend"
    Then only these events are listed: "<listed>"

    Examples:
      | today                | listed                                                                          |
      | Wednesday 2026-12-02 | Light and Stone, Colours for Little Hands, Late Night Jazz, Puppets in the Park |
      | Saturday 2026-12-05  | Light and Stone, Colours for Little Hands, Late Night Jazz, Puppets in the Park |
      | Sunday 2026-12-06    | Light and Stone, Puppets in the Park                                            |

  @extension
  Scenario Outline: The visitor goes to the venue's ticket site, also for a free ticket (extension 4c, BR-03, BR-10)
    When the visitor selects "<event>"
    And the visitor decides to get tickets now
    Then the venue's ticket site opens in a new page
    And the event page stays open

    Examples:
      | event                    |
      | Colours for Little Hands |
      | Puppets in the Park      |

  @exception
  Scenario: There are no upcoming published events (exception 1b)
    Given today is Monday 2027-02-01
    When the visitor asks to see the upcoming events
    Then the message "No events found" is shown

  @exception
  Scenario: No event meets the filters (exception 2c)
    Given no event this weekend is suitable for children
    When the visitor restricts the list to "This weekend, Suitable for children"
    Then the message "No events found" is shown

  @exception
  Scenario: The selected event is no longer available (exception 3b)
    Given "Late Night Jazz" was removed by a curator
    When the visitor selects "Late Night Jazz"
    Then the message "This event is no longer available" is shown

  @exception
  Scenario: Prices and accessibility conditions that were not recorded (exceptions 3c and 3d)
    Given "Puppets in the Park" has no prices recorded
    And the venue "Jardim Botânico" has no accessibility conditions recorded
    When the visitor selects "Puppets in the Park"
    Then the prices are shown as:
      | price                                      |
      | Prices not available, check with the venue |
    And every accessibility condition is shown as "Unknown"
