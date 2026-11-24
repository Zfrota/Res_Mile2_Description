"""Central data model of Artiminium.

Following the BDD tutorial, the whole state of the application lives in one
class, ``Artiminium``. Its methods are the core operations that the use cases
UC-01 to UC-04 need. The state is kept in memory: there is no database, user
interface or network, because the scenarios test behaviour, not technology.
"""

from __future__ import annotations

from dataclasses import dataclass, field
from datetime import date, datetime, time, timedelta
from itertools import count

# ---------------------------------------------------------------------------
# Messages shown to the user (kept here so that scenarios and code agree)
# ---------------------------------------------------------------------------
NO_EVENTS = "No events found"
EVENT_UNAVAILABLE = "This event is no longer available"
PRICES_UNAVAILABLE = "Prices not available, check with the venue"
TICKET_BUTTON = "Buy tickets (opens ticket site)"
FREE_ENTRY = "Free entry, no ticket needed"
TICKETS_AT_VENUE = "Tickets available at the venue"
NO_SUBPUBLICATIONS = "No sub-publications yet"
AUDIO_UNAVAILABLE = "Audio not available, you can read the article below"
REVIEW_NOTE = "Your sub-publication will appear after a curator reviews it"
APPROVED_NOTIFICATION = "Your sub-publication has been approved and is now live!"
QUEUE_EMPTY = "No sub-publications waiting for review"
ALREADY_REVIEWED = "Already reviewed"

PENDING = "Pending review"
APPROVED = "Approved"
REJECTED = "Rejected"

ACCESSIBILITY_CONDITIONS = ("stairs", "lift", "seating", "accessible toilets")


# ---------------------------------------------------------------------------
# Errors: each one matches an exception flow of a use case
# ---------------------------------------------------------------------------
class ArtiminiumError(Exception):
    """Base class: the message is what the user sees."""


class EventUnavailable(ArtiminiumError):
    pass


class SignInRequired(ArtiminiumError):
    pass


class EmptyField(ArtiminiumError):
    def __init__(self, field_name: str):
        super().__init__(f"The {field_name} is required")
        self.field_name = field_name


class NotCurator(ArtiminiumError):
    pass


class ReasonRequired(ArtiminiumError):
    pass


class AlreadyReviewed(ArtiminiumError):
    def __init__(self, status: str):
        super().__init__(ALREADY_REVIEWED)
        self.status = status


class InvalidAccount(ArtiminiumError):
    pass


# ---------------------------------------------------------------------------
# Entities (see the domain model: ArtEvent, SubPublication, ArtAdmirer, Curator)
# ---------------------------------------------------------------------------
@dataclass
class Price:
    ticket_type: str
    cents: int
    covers: str

    def label(self) -> str:
        euros, cents = divmod(self.cents, 100)
        return f"{euros},{cents:02d} €"


@dataclass
class ArtEvent:
    id: int
    title: str
    venue: str
    day: date
    start: time
    kids: bool = False
    minimum_age: int = 0
    description: str = ""
    prices: list[Price] = field(default_factory=list)
    accessibility: dict[str, bool] = field(default_factory=dict)
    ticket_link: str | None = None
    free: bool = False
    published: bool = True

    def lowest_price(self) -> str:
        if self.free or not self.prices:
            return "Free" if self.free else "-"
        return min(self.prices, key=lambda p: p.cents).label()


@dataclass
class CuratedArticle:
    id: int
    event_id: int
    title: str
    author: str
    text: str
    audio_available: bool = True
    published: bool = True


@dataclass
class User:
    email: str
    password: str
    role: str = "member"  # "member" (art admirer) or "curator"


@dataclass
class SubPublication:
    id: int
    article_id: int
    author: str
    title: str
    text: str
    submitted_at: datetime
    status: str = PENDING
    reason: str | None = None


@dataclass
class AudioPlayer:
    article_id: int
    playing: bool = True
    position_seconds: int = 0


# ---------------------------------------------------------------------------
# The single, central model
# ---------------------------------------------------------------------------
class Artiminium:
    def __init__(self, today: date | None = None):
        self.today = today or date.today()
        self.events: dict[int, ArtEvent] = {}
        self.articles: dict[int, CuratedArticle] = {}
        self.users: dict[str, User] = {}
        self.subpublications: dict[int, SubPublication] = {}
        self.notifications: dict[str, list[str]] = {}
        self._ids = count(1)

    # ----- Event Catalogue (UC-01) -------------------------------------
    def publish_event(self, **data) -> ArtEvent:
        event = ArtEvent(id=next(self._ids), **data)
        self.events[event.id] = event
        return event

    def find_event(self, title: str) -> ArtEvent:
        for event in self.events.values():
            if event.title == title:
                return event
        raise KeyError(title)

    def weekend_days(self) -> set[date]:
        """BR-02: the next Saturday and Sunday; on a Sunday, only that Sunday."""
        weekday = self.today.weekday()  # Monday = 0 ... Sunday = 6
        if weekday == 6:
            return {self.today}
        saturday = self.today + timedelta(days=(5 - weekday) % 7)
        return {saturday, saturday + timedelta(days=1)}

    def list_events(self, this_weekend: bool = False, kids: bool = False) -> list[ArtEvent]:
        """BR-01, BR-03: upcoming published events, filters combined with AND."""
        events = [e for e in self.events.values() if e.published and e.day >= self.today]
        if this_weekend:
            days = self.weekend_days()
            events = [e for e in events if e.day in days]
        if kids:
            events = [e for e in events if e.kids]
        return sorted(events, key=lambda e: (e.day, e.start))

    def open_event(self, event_id: int) -> dict:
        """UC-01 steps 8-12: the event page, in the order the parent reads it."""
        event = self.events.get(event_id)
        if event is None or not event.published or event.day < self.today:
            raise EventUnavailable(EVENT_UNAVAILABLE)
        return {
            "header": [event.day, event.start, event.venue, event.minimum_age, event.description],
            "prices": self.price_lines(event),
            "accessibility": self.accessibility(event),
            "ticket": self.ticket_option(event),
        }

    def price_lines(self, event: ArtEvent) -> list[str]:
        if not event.prices:
            return [PRICES_UNAVAILABLE]
        return [f"{p.ticket_type}: {p.label()} ({p.covers})" for p in event.prices]

    def accessibility(self, event: ArtEvent) -> dict[str, str]:
        """BR-07: every condition is yes, no or unknown, never blank."""
        shown = {}
        for condition in ACCESSIBILITY_CONDITIONS:
            value = event.accessibility.get(condition)
            shown[condition] = "unknown" if value is None else ("yes" if value else "no")
        return shown

    def ticket_option(self, event: ArtEvent) -> dict:
        """UC-01 steps 13-14 and alternatives 13b, 13c."""
        if event.free:
            return {"message": FREE_ENTRY}
        if not event.ticket_link:
            return {"message": TICKETS_AT_VENUE}
        return {"button": TICKET_BUTTON, "opens": event.ticket_link, "new_page": True}

    # ----- Curated articles (UC-02) ------------------------------------
    def publish_article(self, event_id: int, **data) -> CuratedArticle:
        article = CuratedArticle(id=next(self._ids), event_id=event_id, **data)
        self.articles[article.id] = article
        return article

    def article_for(self, event_id: int) -> CuratedArticle | None:
        for article in self.articles.values():
            if article.event_id == event_id and article.published:
                return article
        return None

    def event_page_options(self, event_id: int) -> list[str]:
        """BR-01 of UC-02: 'About this exhibition' only when there is an article."""
        options = ["Share"]
        if self.article_for(event_id):
            options.append("About this exhibition")
        return options

    def open_article(self, article_id: int) -> dict:
        article = self.articles[article_id]
        visible = self.visible_subpublications(article_id)
        return {
            "title": article.title,
            "author": article.author,
            "text": article.text,
            "subpublications": [sp.title for sp in visible] or [NO_SUBPUBLICATIONS],
            "options": ["Listen to article", "Write a sub-publication"],
        }

    def listen(self, article_id: int) -> AudioPlayer:
        if not self.articles[article_id].audio_available:
            raise ArtiminiumError(AUDIO_UNAVAILABLE)
        return AudioPlayer(article_id=article_id)

    @staticmethod
    def pause(player: AudioPlayer) -> None:
        player.playing = False

    @staticmethod
    def play(player: AudioPlayer) -> None:
        player.playing = True

    # ----- Identity -----------------------------------------------------
    def create_account(self, email: str, password: str, role: str = "member") -> User:
        if "@" not in email or not password:
            raise InvalidAccount("A valid email and password are required")
        user = User(email=email, password=password, role=role)
        self.users[email] = user
        self.notifications.setdefault(email, [])
        return user

    # ----- Community (UC-03, UC-04) -------------------------------------
    def open_subpublication_form(self, user: User | None) -> str:
        if user is None:
            raise SignInRequired("Sign in or create an account to write a sub-publication")
        return REVIEW_NOTE

    def submit_subpublication(self, user: User | None, article_id: int, title: str,
                              text: str, at: datetime | None = None) -> SubPublication:
        """UC-03: BR-01 signed in, BR-03 starts as 'Pending review'."""
        if user is None:
            raise SignInRequired("Sign in or create an account to write a sub-publication")
        if not title.strip():
            raise EmptyField("title")
        if not text.strip():
            raise EmptyField("text")
        sp = SubPublication(id=next(self._ids), article_id=article_id, author=user.email,
                            title=title, text=text, submitted_at=at or datetime.now())
        self.subpublications[sp.id] = sp
        return sp

    def my_subpublications(self, user: User) -> list[tuple[str, str]]:
        return [(sp.title, sp.status) for sp in self.subpublications.values()
                if sp.author == user.email]

    def visible_subpublications(self, article_id: int) -> list[SubPublication]:
        """BR-04 (UC-02) and BR-05 (UC-04): only approved ones, newest first."""
        approved = [sp for sp in self.subpublications.values()
                    if sp.article_id == article_id and sp.status == APPROVED]
        return sorted(approved, key=lambda sp: sp.submitted_at, reverse=True)

    def review_queue(self, curator: User) -> list[SubPublication]:
        """UC-04 BR-02: pending sub-publications, oldest first."""
        self._require_curator(curator)
        pending = [sp for sp in self.subpublications.values() if sp.status == PENDING]
        return sorted(pending, key=lambda sp: sp.submitted_at)

    def approve(self, curator: User, sp_id: int) -> SubPublication:
        sp = self._decidable(curator, sp_id)
        sp.status = APPROVED
        self.notifications[sp.author].append(APPROVED_NOTIFICATION)
        return sp

    def reject(self, curator: User, sp_id: int, reason: str) -> SubPublication:
        """UC-04 BR-03: a rejection is only accepted with a reason."""
        sp = self._decidable(curator, sp_id)
        if not reason or not reason.strip():
            raise ReasonRequired("Write the reason for the rejection")
        sp.status = REJECTED
        sp.reason = reason
        return sp

    def _decidable(self, curator: User, sp_id: int) -> SubPublication:
        """UC-04 BR-01 and BR-04: only curators, and only once."""
        self._require_curator(curator)
        sp = self.subpublications[sp_id]
        if sp.status != PENDING:
            raise AlreadyReviewed(sp.status)
        return sp

    @staticmethod
    def _require_curator(user: User) -> None:
        if user is None or user.role != "curator":
            raise NotCurator("Only curators can review sub-publications")
