"""Steps for UC-01, Choose an Event to Attend."""

from behave import given, then, when

from artiminium import NO_EVENTS, Price
from steps_common import attempt, names


# ----- Given --------------------------------------------------------------
@given('"{title}" has these prices:')
def step_prices(context, title):
    context.app.find_event(title).prices = [
        Price(r["ticket type"], round(float(r["price"]) * 100), r["covers"]) for r in context.table]


@given('the venue "{name}" has these accessibility conditions:')
def step_accessibility(context, name):
    context.app.venue(name).accessibility = {r["condition"]: r["available"] == "yes"
                                             for r in context.table}


@given('"{title}" has no prices recorded')
def step_no_prices(context, title):
    context.app.find_event(title).prices = []


@given('the venue "{name}" has no accessibility conditions recorded')
def step_no_accessibility(context, name):
    context.app.venue(name).accessibility = {}


@given("no event this weekend is suitable for children")
def step_no_children_events(context):
    for event in context.app.list_events(this_weekend=True):
        event.suitable_for_children = False


@given('"{title}" was removed by a curator')
def step_removed(context, title):
    context.app.find_event(title).published = False


# ----- When ---------------------------------------------------------------
def show_list(context, filters=()):
    context.listed = context.app.list_events(this_weekend="This weekend" in filters,
                                             children="Suitable for children" in filters)
    context.message = None if context.listed else NO_EVENTS


@when("the visitor asks to see the upcoming events")
def step_upcoming(context):
    show_list(context)


@when('the visitor restricts the list to "{filters}"')
def step_restrict(context, filters):
    show_list(context, names(filters))


@when('the visitor selects "{title}"')
def step_select(context, title):
    context.event = context.app.find_event(title)
    context.page = attempt(context, lambda: context.app.event_page(context.event.id))


@when("the visitor decides to get tickets now")
def step_tickets(context):
    context.opened = context.app.go_to_ticket_site(context.event.id)


# ----- Then ---------------------------------------------------------------
@then("the events are listed as:")
def step_listed_as(context):
    shown = [[e.title, e.venue.name, e.starts.isoformat(), e.lowest_price()] for e in context.listed]
    expected = [[r["title"], r["venue"], r["date"], r["lowest price"]] for r in context.table]
    assert shown == expected, shown


@then('only these events are listed: "{expected}"')
def step_only_listed(context, expected):
    assert [e.title for e in context.listed] == names(expected), [e.title for e in context.listed]


@then("the date, time, venue, minimum age and description are shown before the prices")
def step_practical_first(context):
    keys = list(context.page)
    assert keys.index("practical information") < keys.index("prices") < keys.index("accessibility")
    e = context.event
    assert context.page["practical information"] == [e.starts, e.start_time, e.venue.name,
                                                     e.minimum_age, e.description]


@then("the prices are shown as:")
def step_prices_shown(context):
    assert context.page["prices"] == [r["price"] for r in context.table], context.page["prices"]


@then("the accessibility conditions are shown as:")
def step_accessibility_shown(context):
    expected = {r["condition"]: r["shown"] for r in context.table}
    assert context.page["accessibility"] == expected, context.page["accessibility"]


@then('every accessibility condition is shown as "{value}"')
def step_all_unknown(context, value):
    assert set(context.page["accessibility"].values()) == {value}, context.page["accessibility"]


@then("the venue's ticket site opens in a new page")
def step_ticket_site(context):
    assert context.opened["opens"] == context.event.ticket_link and context.opened["new page"]
    assert context.opened["label"] == "Buy tickets (opens ticket site)"


@then("the event page stays open")
def step_page_open(context):
    assert context.page is not None
