"""Steps for UC-02, Submit a Sub-publication, and UC-03, Review a Sub-publication."""

from behave import given, then, when

from artiminium import QUEUE_EMPTY, SUBMITTED
from steps_common import article_named, attempt, names, stamp, subpublication_by


def curator(context, email):
    return context.app.users[email]


def any_curator(context):
    return next(u for u in context.app.users.values() if u.role == "Curator")


# ----- UC-02: submit --------------------------------------------------------
@when('the {who} asks to write a sub-publication under "{article_title}"')
def step_ask_to_write(context, who, article_title):
    context.article = article_named(context, article_title)
    context.told = attempt(context, lambda: context.app.write_subpublication(context.user))


@when('the visitor creates an account with the email "{email}" and a password')
def step_create_account(context, email):
    context.user = attempt(context, lambda: context.app.create_account(email, "a-password"))


@when('the member submits the critique "{text:Text}"')
def step_submit(context, text):
    sp = attempt(context, lambda: context.app.submit_subpublication(
        context.user, context.article.id, text))
    if sp:
        context.told = SUBMITTED


@then('the sub-publication by "{author}" is in the review queue')
def step_in_queue(context, author):
    assert author in [sp.author for sp in context.app.review_queue(any_curator(context))]


@when('the member opens "My sub-publications"')
def step_my_list(context):
    context.my_list = context.app.my_subpublications(context.user)


@then("the member sees:")
def step_member_sees(context):
    assert context.my_list == [(r["critique"], r["status"]) for r in context.table], context.my_list


@then("no sub-publication is stored")
def step_nothing_stored(context):
    assert not context.app.subpublications


# ----- UC-03: review --------------------------------------------------------
@given('the curator "{email}" has approved the sub-publication by "{author}"')
def step_already_approved(context, email, author):
    context.app.approve(curator(context, email), subpublication_by(context, author).id)


@given("every sub-publication has already been reviewed")
def step_all_reviewed(context):
    reviewer = any_curator(context)
    for sp in context.app.review_queue(reviewer):
        context.app.approve(reviewer, sp.id)


@when('the curator "{email}" opens the review queue')
def step_open_queue(context, email):
    context.reviewer = curator(context, email)
    queue = context.app.review_queue(context.reviewer)
    context.message = None if queue else QUEUE_EMPTY


@then('the queue lists the sub-publications by: "{authors}"')
def step_queue(context, authors):
    queue = [sp.author for sp in context.app.review_queue(context.reviewer)]
    assert queue == names(authors), queue


@when('the curator approves the sub-publication by "{author}" at {moment}')
def step_approve(context, author, moment):
    sp = subpublication_by(context, author)
    attempt(context, lambda: context.app.approve(context.reviewer, sp.id, at=stamp(moment)))


@then('it records the reviewer "{email}" and the time {moment}')
def step_recorded(context, email, moment):
    sp = next(sp for sp in context.app.subpublications.values() if sp.reviewed_by)
    assert (sp.reviewed_by, sp.reviewed_at) == (email, stamp(moment)), (sp.reviewed_by, sp.reviewed_at)


@then('"{author}" sees it as "{status}" in "My sub-publications"')
def step_author_sees(context, author, status):
    mine = context.app.my_subpublications(context.app.users[author])
    assert [s for _, s in mine] == [status], mine


@when('the curator "{email}" rejects the sub-publication by "{author}" with the reason "{reason:Text}"')
def step_reject(context, email, author, reason):
    context.reviewer = curator(context, email)
    sp = subpublication_by(context, author)
    attempt(context, lambda: context.app.reject(context.reviewer, sp.id, reason))


@then('"{author}" sees the reason "{reason}"')
def step_sees_reason(context, author, reason):
    sp = subpublication_by(context, author)
    assert sp.rejection_reason == reason, sp.rejection_reason


@when('"{email}" tries to approve the sub-publication by "{author}"')
def step_member_approves(context, email, author):
    user = context.app.users[email]
    attempt(context, lambda: context.app.approve(user, subpublication_by(context, author).id))
