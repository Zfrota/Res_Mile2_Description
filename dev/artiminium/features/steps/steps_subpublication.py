"""Steps for UC-03, Submit a sub-publication, and UC-04, Review a sub-publication."""

from behave import given, then, when

from artiminium import QUEUE_EMPTY
from steps_common import article_named, attempt, names, subpublication_named


def curator(context, email):
    return context.app.users[email]


# ----- UC-03: submit --------------------------------------------------------
@when('the {who} opens the sub-publication form under "{article_title}"')
def step_open_form(context, who, article_title):
    context.article = article_named(context, article_title)
    context.form_note = attempt(context, lambda: context.app.open_subpublication_form(context.user))


@then('the member is told "{note}"')
def step_told(context, note):
    assert context.form_note == note, context.form_note


@then("the visitor is asked to sign in or create an account")
def step_asked_to_sign_in(context):
    assert context.form_note is None
    assert context.message == "Sign in or create an account to write a sub-publication"


@when('the visitor creates an account with the email "{email}" and a password')
def step_create_account(context, email):
    context.user = attempt(context, lambda: context.app.create_account(email, "a-password"))


@when('the {who} submits the title "{title:Text}" and the text "{text:Text}"')
def step_submit(context, who, title, text):
    article = context.article
    attempt(context, lambda: context.app.submit_subpublication(context.user, article.id, title, text))


@then('the sub-publication "{title}" has the status "{status}"')
def step_status(context, title, status):
    assert subpublication_named(context, title).status == status


@then("""\"{title}" is in the curators' review queue""")
def step_in_queue(context, title):
    any_curator = next(u for u in context.app.users.values() if u.role == "curator")
    assert title in [sp.title for sp in context.app.review_queue(any_curator)]


@when('the member opens "My sub-publications"')
def step_my_list(context):
    context.my_list = context.app.my_subpublications(context.user)


@then('the member sees "{title}" with the status "{status}"')
def step_member_sees(context, title, status):
    assert (title, status) in context.my_list, context.my_list


@then("no sub-publication is saved")
def step_nothing_saved(context):
    assert not context.app.subpublications


# ----- UC-04: review --------------------------------------------------------
@given('the curator "{email}" has approved "{title}"')
def step_already_approved(context, email, title):
    context.app.approve(curator(context, email), subpublication_named(context, title).id)


@given("every sub-publication has already been reviewed")
def step_all_reviewed(context):
    any_curator = next(u for u in context.app.users.values() if u.role == "curator")
    for sp in context.app.review_queue(any_curator):
        context.app.approve(any_curator, sp.id)


@when('the curator "{email}" opens the review queue')
def step_open_queue(context, email):
    context.reviewer = curator(context, email)
    context.queue = context.app.review_queue(context.reviewer)
    context.message = None if context.queue else QUEUE_EMPTY


@then('the queue lists: "{expected}"')
def step_queue_lists(context, expected):
    reviewer = getattr(context, "reviewer", None) or curator(context, "ana@artiminium.pt")
    queue = [sp.title for sp in context.app.review_queue(reviewer)]
    assert queue == names(expected), queue


@when('the curator approves "{title}"')
def step_approve(context, title):
    attempt(context, lambda: context.app.approve(context.reviewer, subpublication_named(context, title).id))


@when('the curator "{email}" rejects "{title}" with the reason "{reason:Text}"')
def step_reject(context, email, title, reason):
    context.reviewer = curator(context, email)
    sp = subpublication_named(context, title)
    attempt(context, lambda: context.app.reject(context.reviewer, sp.id, reason))


@when('"{email}" tries to approve "{title}"')
def step_member_approves(context, email, title):
    user = context.app.users[email]
    attempt(context, lambda: context.app.approve(user, subpublication_named(context, title).id))


@then('"{email}" is notified "{text}"')
def step_notified(context, email, text):
    assert text in context.app.notifications[email], context.app.notifications[email]


@then('"{email}" sees "{title}" rejected with the reason "{reason}"')
def step_sees_reason(context, email, title, reason):
    sp = subpublication_named(context, title)
    assert sp.author == email and sp.status == "Rejected" and sp.reason == reason
