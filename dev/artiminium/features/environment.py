"""behave hooks: every scenario starts with a fresh, empty Artiminium model."""

import os
import sys

sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), "..")))

from artiminium import Artiminium  # noqa: E402


def before_scenario(context, scenario):
    context.app = Artiminium()
    context.message = None   # last message shown to the user
    context.told = None      # last confirmation or note shown to the user
    context.listed = None    # events currently listed
    context.event = None     # event currently selected
    context.page = None      # event page currently open
    context.opened = None    # external site opened
    context.article = None   # curated article in the scenario
    context.view = None      # article view currently open
    context.player = None    # audio player
    context.user = None      # signed-in user (None = visitor without account)
    context.reviewer = None  # curator reviewing
