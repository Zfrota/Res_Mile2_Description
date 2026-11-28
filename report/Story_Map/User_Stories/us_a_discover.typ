
#figure(
  kind: table,
  caption: [User stories for activity A, Discover events (steps: browse upcoming events, filter, search).],
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, 2fr, auto, auto, 2fr),
      align: (left + top, left + top, center + top, center + top, left + top),
      inset: 5pt,
      stroke: 0.5pt + gray,
      fill: (_, y) => if y == 0 { luma(230) },
      table.header([*ID*], [*User story*], [*Persona*], [*Release*], [*Acceptance criterion*]),

      [US-01],
      [As a parent planning the weekend, I want to see upcoming cultural events in Coimbra listed by date, so that I don't have to check several venue websites.],
      [P1], [MVP],
      [Given published events exist, when I open the events list, then I see upcoming events ordered by date, each with title, venue, date and lowest price.],

      [US-02],
      [As a parent planning a family outing, I want to filter events to this weekend, so that I only see events my family can attend.],
      [P1], [MVP],
      [Given events on several dates, when I select "This weekend", then only events on the coming Saturday or Sunday are listed.],

      [US-03],
      [As a parent, I want to filter events marked as suitable for children, so that I don't choose something inappropriate for my kids.],
      [P1], [MVP],
      [Given some events are marked suitable for children, when I select "Kids", then only those events are listed.],

      [US-04],
      [As a visitor, I want to see which filters are applied and how many events match, with an option to clear them, so that I know the list is filtered (HE-1).],
      [P1], [Release 2],
      [Given I applied two filters, when the list refreshes, then I see both filters as chips, the number of results and a "Clear" option.],

      [US-05],
      [As a visitor with reduced mobility, I want to filter events to venues with step-free access, so that I only see places I can reach (HE-2).],
      [P3], [Release 2],
      [Given venues with and without step-free access, when I select "Step-free", then only events at step-free venues are listed.],

      [US-06],
      [As a visitor on a tight budget, I want to filter free events, so that I can plan outings that cost nothing (HE-2).],
      [P1], [Release 2],
      [Given free and paid events, when I select "Free", then only events with a price of 0 are listed.],

      [US-07],
      [As a visitor who heard about an exhibition, I want to search events by artist name, so that I can find it even if I forgot its title.],
      [P3], [Release 2],
      [Given an exhibition of a known artist, when I search part of the artist's name, then that exhibition appears in the results.],

      [US-08],
      [As a visitor, I want a clear message when no event matches, with a way to clear the filters, so that I am not left with an empty screen (HE-14).],
      [P1], [Later],
      [Given filters that match nothing, when the list loads, then I see "No events found" and a "Clear filters" button.],
    )
  },
) <tab:us-a>
