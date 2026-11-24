"""Steps for UC-02, Read a curated article (read_article.feature)."""

from behave import given, then, when

from steps_common import article_named, attempt, names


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
@when('the parent taps "About this exhibition"')
def step_open_article(context):
    article = context.article
    assert "About this exhibition" in context.app.event_page_options(article.event_id)
    context.article_view = context.app.open_article(article.id)


@when('the parent taps "Listen to article"')
def step_listen(context):
    context.player = attempt(context, lambda: context.app.listen(context.article.id))


@when("the audio has played {seconds:d} seconds and the parent pauses it")
def step_pause(context, seconds):
    context.player.position_seconds = seconds
    context.app.pause(context.player)


@when("the parent taps play")
def step_play(context):
    context.app.play(context.player)


# ----- Then ---------------------------------------------------------------
@then('the option "{option}" is shown')
def step_option_shown(context, option):
    assert option in context.app.event_page_options(context.event.id)


@then('the option "{option}" is not shown')
def step_option_not_shown(context, option):
    assert option not in context.app.event_page_options(context.event.id)


@then('the article "{title}" by "{author}" is shown')
def step_article_shown(context, title, author):
    view = context.article_view
    assert (view["title"], view["author"]) == (title, author), view
    assert view["text"]


@then('the option "{option}" is shown under the article')
def step_article_option(context, option):
    assert option in context.article_view["options"]


@then("the article is playing")
def step_playing(context):
    assert context.player is not None and context.player.playing


@then("the article is paused at {seconds:d} seconds")
def step_paused(context, seconds):
    assert not context.player.playing and context.player.position_seconds == seconds


@then("the article is playing from {seconds:d} seconds")
def step_playing_from(context, seconds):
    assert context.player.playing and context.player.position_seconds == seconds
