"""Steps shared by several features: dates, events, articles, users and messages."""

from datetime import date, datetime, time

import parse
from behave import given, register_type, then

from artiminium import ArtiminiumError, Price


@parse.with_pattern(r'[^"]*')
def parse_text(text):
    """Quoted text that may be empty (used for empty fields and reasons)."""
    return text


register_type(Text=parse_text)


def names(text):
    """Split 'A, B, C' into ['A', 'B', 'C']."""
    return [n.strip() for n in text.split(",") if n.strip()]


def attempt(context, action):
    """Run an action and keep the message of any error it raises (exception flows)."""
    context.message = None
    try:
        return action()
    except ArtiminiumError as error:
        context.message = str(error)
        return None


# ----- Dates ------------------------------------------------------------
@given("today is {weekday} {day:ti}")
def step_today(context, weekday, day):
    context.app.today = day.date()
    assert context.app.today.strftime("%A") == weekday, f"{day:%Y-%m-%d} is not a {weekday}"


# ----- Events -----------------------------------------------------------
@given("these events are published:")
def step_events_published(context):
    for row in context.table:
        context.app.publish_event(
            title=row["title"],
            venue=row["venue"],
            day=date.fromisoformat(row["date"]),
            start=time.fromisoformat(row["start"]),
            kids=row["kids"] == "yes",
            ticket_link=row["ticket link"] or None,
            prices=[Price("Adult", 800, "1 adult")],
        )


@given('"{title}" has these prices:')
def step_prices(context, title):
    event = context.app.find_event(title)
    event.prices = [Price(r["ticket type"], round(float(r["price"]) * 100), r["covers"])
                    for r in context.table]


@given('"{title}" has these accessibility conditions:')
def step_accessibility(context, title):
    event = context.app.find_event(title)
    event.accessibility = {r["condition"]: r["available"] == "yes" for r in context.table}


# ----- Articles and sub-publications --------------------------------------
@given('"{event_title}" has the curated article "{article_title}" by "{author}"')
def step_article(context, event_title, article_title, author):
    event = context.app.find_event(event_title)
    context.article = context.app.publish_article(
        event.id, title=article_title, author=author,
        text="An introduction to the exhibition for non-specialists.")


def article_named(context, title):
    return next(a for a in context.app.articles.values() if a.title == title)


def subpublication_named(context, title):
    return next(sp for sp in context.app.subpublications.values() if sp.title == title)


@given('these sub-publications were submitted under "{article_title}":')
def step_subpublications(context, article_title):
    article = article_named(context, article_title)
    for row in context.table:
        author = context.app.users.get(row["author"]) or context.app.create_account(row["author"], "secret")
        sp = context.app.submit_subpublication(
            author, article.id, row["title"], "Text of the critique.",
            at=datetime.strptime(row["submitted"], "%Y-%m-%d %H:%M"))
        sp.status = row["status"]


# ----- Users ------------------------------------------------------------
@given('"{email}" is a curator')
def step_curator(context, email):
    context.app.create_account(email, "secret", role="curator")


@given('"{email}" is a signed-in member')
def step_signed_in_member(context, email):
    context.user = context.app.users.get(email) or context.app.create_account(email, "secret")


@given("the visitor is not signed in")
def step_visitor(context):
    context.user = None


# ----- Messages -----------------------------------------------------------
@then('the message "{message}" is shown')
def step_message(context, message):
    assert context.message == message, f"expected {message!r}, got {context.message!r}"


@then('the sub-publications shown under the article are: "{expected}"')
def step_shown_under_article(context, expected):
    view = context.app.open_article(context.article.id)
    assert view["subpublications"] == names(expected), view["subpublications"]
