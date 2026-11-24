"""behave hooks: every scenario starts with a fresh, empty Artiminium model."""

import os
import sys

sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), "..")))

from artiminium import Artiminium  # noqa: E402


def before_scenario(context, scenario):
    context.app = Artiminium()
    context.message = None      # last message shown to the user
    context.listed = None       # events currently listed
    context.filters = set()     # filters currently selected
    context.page = None         # event page currently open
    context.article = None      # curated article currently open
    context.article_view = None
    context.player = None       # audio player of the article
    context.user = None         # signed-in user (None = visitor)
    context.my_list = None
    context.queue = None
