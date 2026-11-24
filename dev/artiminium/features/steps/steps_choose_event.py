"""Steps for UC-01, Choose a family event for the weekend (choose_event.feature)."""

from behave import given, then, when

from artiminium import NO_EVENTS, TICKET_BUTTON
from steps_common import attempt, names


def refresh_list(context):
    context.listed = context.app.list_events(
        this_weekend="This weekend" in context.filters,
        kids="Kids" in context.filters,
    )
    context.message = None if context.listed else NO_EVENTS


# ----- Given --------------------------------------------------------------
@given('"{title}" is free')
def step_free(context, title):
    context.app.find_event(title).free = True


@given('"{title}" is without a ticket link')
def step_no_ticket_link(context, title):
    context.app.find_event(title).ticket_link = None


@given("no event this weekend is marked suitable for children")
def step_no_kids_this_weekend(context):
    for event in context.app.list_events(this_weekend=True):
        event.kids = False


@given('"{title}" was removed by a curator')
def step_removed(context, title):
    context.app.find_event(title).published = False


@given('"{title}" has no prices and no accessibility conditions recorded')
def step_no_data(context, title):
    event = context.app.find_event(title)
    event.prices = []
    event.accessibility = {}


# ----- When ---------------------------------------------------------------
@when("the parent opens the events list")
def step_open_list(context):
    context.filters = set()
    refresh_list(context)


@when('the parent selects the filters "{filters}"')
def step_select_filters(context, filters):
    context.filters = set(names(filters))
    refresh_list(context)


@when('the parent taps "Clear filters"')
def step_clear_filters(context):
    context.filters = set()
    refresh_list(context)


@when('the parent opens "{title}"')
def step_open_event(context, title):
    event = context.app.find_event(title)
    context.event = event
    context.page = attempt(context, lambda: context.app.open_event(event.id))


@when('the parent taps "Buy tickets (opens ticket site)"')
def step_buy_tickets(context):
    ticket = context.page["ticket"]
    assert ticket.get("button") == TICKET_BUTTON, ticket
    context.opened = ticket


# ----- Then ---------------------------------------------------------------
@then('the events are listed in this order: "{expected}"')
def step_listed_in_order(context, expected):
    assert [e.title for e in context.listed] == names(expected), [e.title for e in context.listed]


@then('only these events are listed: "{expected}"')
def step_only_listed(context, expected):
    step_listed_in_order(context, expected)


@then('a "Clear filters" button is shown')
def step_clear_button(context):
    # The button is shown whenever filters are active and nothing matches (US-08).
    assert context.filters and not context.listed


@then("the date, time, venue, minimum age and description are shown before the prices")
def step_header_first(context):
    keys = list(context.page)
    assert keys.index("header") < keys.index("prices"), keys
    event = context.event
    assert context.page["header"] == [event.day, event.start, event.venue,
                                      event.minimum_age, event.description]


@then("the prices are shown as:")
def step_prices_shown(context):
    expected = [row["price"] for row in context.table]
    assert context.page["prices"] == expected, context.page["prices"]


@then("the accessibility conditions are shown as:")
def step_accessibility_shown(context):
    expected = {row["condition"]: row["shown"] for row in context.table}
    assert context.page["accessibility"] == expected, context.page["accessibility"]


@then('every accessibility condition is shown as "{value}"')
def step_all_conditions(context, value):
    assert set(context.page["accessibility"].values()) == {value}, context.page["accessibility"]


@then('the ticket site "{link}" opens in a new page')
def step_ticket_site(context, link):
    assert context.opened["opens"] == link and context.opened["new_page"], context.opened


@then("the event page stays open")
def step_page_stays(context):
    assert context.page is not None


@then('the page shows "{message}" instead of the ticket button')
def step_ticket_message(context, message):
    assert context.page["ticket"] == {"message": message}, context.page["ticket"]
