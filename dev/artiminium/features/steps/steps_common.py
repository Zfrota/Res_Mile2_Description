"""Steps shared by several use cases: dates, events, articles, users and messages."""

from datetime import date, datetime, time

import parse
from behave import given, register_type, then

from artiminium import ArtiminiumError, CURATOR, Price


@parse.with_pattern(r'[^"]*')
def parse_text(text):
    """Quoted text that may be empty (empty critiques and reasons)."""
    return text


register_type(Text=parse_text)


def names(text):
    """Split 'A, B, C' into ['A', 'B', 'C']."""
    return [n.strip() for n in text.split(", ") if n.strip()]


def attempt(context, action):
    """Run an action; if it fails, keep the message the user sees (exception flows)."""
    context.message = None
    try:
        return action()
    except ArtiminiumError as error:
        context.message = str(error)
        return None


def article_named(context, title):
    return next(a for a in context.app.articles.values() if a.title == title)


def subpublication_by(context, author):
    return next(sp for sp in context.app.subpublications.values() if sp.author == author)


def stamp(text):
    return datetime.strptime(text, "%Y-%m-%d %H:%M")


# ----- Dates ------------------------------------------------------------
@given("today is {weekday} {day}")
def step_today(context, weekday, day):
    context.app.today = date.fromisoformat(day)
    assert context.app.today.strftime("%A") == weekday, f"{day} is not a {weekday}"


# ----- Events and articles ------------------------------------------------
@given("these events are published:")
def step_events(context):
    for row in context.table:
        context.app.publish_event(
            title=row["title"],
            venue=context.app.venue(row["venue"]),
            starts=date.fromisoformat(row["starts"]),
            ends=date.fromisoformat(row["ends"]),
            start_time=time.fromisoformat(row["time"]),
            suitable_for_children=row["suitable for children"] == "yes",
            prices=[Price("Adult", round(float(row["adult price"]) * 100), "1 adult")],
            ticket_link=f"https://tickets.example/{row['title'].lower().replace(' ', '-')}",
        )


@given('"{event_title}" has the curated article "{article_title}" by "{curator}"')
def step_article(context, event_title, article_title, curator):
    event = context.app.find_event(event_title)
    context.article = context.app.publish_article(
        event.id, title=article_title, curator=curator,
        text="An introduction to the exhibition for non-specialists.")


@given('these sub-publications were submitted under "{article_title}":')
def step_subpublications(context, article_title):
    article = article_named(context, article_title)
    for row in context.table:
        author = context.app.users.get(row["author"]) or context.app.create_account(row["author"], "secret")
        sp = context.app.submit_subpublication(author, article.id, row["critique"], at=stamp(row["submitted"]))
        sp.status = row["status"]


# ----- Users ------------------------------------------------------------
@given('"{email}" is a curator')
def step_curator(context, email):
    context.app.create_account(email, "secret", role=CURATOR)


@given('"{email}" is a signed-in member')
def step_member(context, email):
    context.user = context.app.users.get(email) or context.app.create_account(email, "secret")


@given("the visitor is not signed in")
def step_visitor(context):
    context.user = None


# ----- Shared outcomes -----------------------------------------------------
@then('the message "{message}" is shown')
def step_message(context, message):
    assert context.message == message, f"expected {message!r}, got {context.message!r}"


@then('the member is told "{note}"')
def step_told(context, note):
    assert context.told == note, context.told


@then('the sub-publications shown under the article are: "{expected}"')
def step_shown_under_article(context, expected):
    view = context.app.read_article(context.article.id)
    assert view["sub-publications"] == names(expected), view["sub-publications"]


@then('the sub-publication by "{author}" is "{status}"')
def step_status(context, author, status):
    assert subpublication_by(context, author).status == status


@then('the domain event "{name}" is recorded')
def step_domain_event(context, name):
    assert name in [e for e, _ in context.app.domain_events], context.app.domain_events
