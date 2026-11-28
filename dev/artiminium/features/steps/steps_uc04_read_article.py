"""Steps for UC-04, Read a Curated Article."""

from behave import given, then, when

from artiminium import LISTEN, READ_ARTICLE, WRITE
from steps_common import article_named, attempt


# ----- Given --------------------------------------------------------------
@given('every sub-publication under "{article_title}" is still "Pending review"')
def step_all_pending(context, article_title):
    article = article_named(context, article_title)
    for sp in context.app.subpublications.values():
        if sp.article_id == article.id:
            sp.status = "Pending review"


@given('the audio of "{article_title}" is not available')
def step_no_audio(context, article_title):
    article_named(context, article_title).audio_available = False


# ----- When ---------------------------------------------------------------
@when("the visitor asks to read the curated article")
def step_read(context):
    context.view = attempt(context, lambda: context.app.read_article(context.article.id))


@when('the curator unpublishes "{article_title}"')
def step_unpublish(context, article_title):
    article_named(context, article_title).published = False


@when("the visitor asks to listen to the article")
def step_listen(context):
    context.player = attempt(context, lambda: context.app.listen(context.article.id))


@when("the visitor pauses it after {seconds:d} seconds")
def step_pause(context, seconds):
    context.player.position_seconds = seconds
    context.player.playing = False


@when("the visitor resumes it")
def step_resume(context):
    context.player.playing = True


# ----- Then ---------------------------------------------------------------
@then('the article "{title}" by the curator "{curator}" is shown')
def step_article_shown(context, title, curator):
    assert (context.view["title"], context.view["curator"]) == (title, curator), context.view
    assert context.view["text"]


@then("the visitor can listen to the article")
def step_can_listen(context):
    assert LISTEN in context.view["options"]


@then("the visitor can write a sub-publication")
def step_can_write(context):
    assert WRITE in context.view["options"]


@then("the option to read the curated article is {offered}")
def step_offered(context, offered):
    assert (READ_ARTICLE in context.page["options"]) == (offered == "shown"), context.page["options"]


@then("the article is being read aloud")
def step_playing(context):
    assert context.player is not None and context.player.playing


@then("the article is paused at {seconds:d} seconds")
def step_paused(context, seconds):
    assert not context.player.playing and context.player.position_seconds == seconds


@then("the article is being read aloud from {seconds:d} seconds")
def step_playing_from(context, seconds):
    assert context.player.playing and context.player.position_seconds == seconds
