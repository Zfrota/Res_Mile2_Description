"""Central data model of Artiminium.

Following the BDD tutorial, the whole state of the application lives in one
class, ``Artiminium``. Its methods are the core operations that the use cases
UC-01 to UC-04 need, and each business rule (BR-xx) is enforced in one place.
The state is kept in memory: there is no database, user interface or network,
because the scenarios test behaviour, not technology.

Use cases: UC-01 Choose an Event to Attend, UC-02 Submit a Sub-publication,
UC-03 Review a Sub-publication, UC-04 Read a Curated Article.
"""

from __future__ import annotations

from dataclasses import dataclass, field
from datetime import date, datetime, time, timedelta
from itertools import count

# ---------------------------------------------------------------------------
# Words and messages of the ubiquitous language (same as the use cases)
# ---------------------------------------------------------------------------
NO_EVENTS = "No events found"
EVENT_UNAVAILABLE = "This event is no longer available"
PRICES_UNAVAILABLE = "Prices not available, check with the venue"
TICKET_BUTTON = "Buy tickets (opens ticket site)"
READ_ARTICLE = "Read the curated article"
LISTEN = "Listen to the article"
WRITE = "Write a sub-publication"
NO_SUBPUBLICATIONS = "No sub-publications yet"
ARTICLE_UNAVAILABLE = "This article is no longer available"
AUDIO_UNAVAILABLE = "Audio not available, you can read the article"
EDITOR_NOTE = "Sub-publications appear after a curator reviews them"
SUBMITTED = "Your sub-publication will appear after review"
SIGN_IN = "Sign in or create an account to write a sub-publication"
TEXT_REQUIRED = "The text is required"
INVALID_ACCOUNT = "A valid email and password are required"
QUEUE_EMPTY = "No sub-publications waiting for review"
REASON_REQUIRED = "Write the reason for the rejection"
ALREADY_REVIEWED = "Already reviewed"
NOT_CURATOR = "Only curators can review sub-publications"

PENDING, APPROVED, REJECTED = "Pending review", "Approved", "Rejected"
MEMBER, CURATOR = "Member", "Curator"

ACCESSIBILITY_CONDITIONS = ("step-free access", "lift", "seating", "accessible toilets")


# ---------------------------------------------------------------------------
# Errors: each one is an exception flow of a use case; its text is what the user sees
# ---------------------------------------------------------------------------
class ArtiminiumError(Exception):
    pass


# ---------------------------------------------------------------------------
# Entities and value objects (see the domain model)
# ---------------------------------------------------------------------------
@dataclass
class Price:
    """Value object: one ticket type of an event (BR-08)."""
    ticket_type: str
    cents: int
    covers: str

    def amount(self) -> str:
        if self.cents == 0:
            return "Free"
        euros, cents = divmod(self.cents, 100)
        return f"{euros},{cents:02d} €"


@dataclass
class Venue:
    name: str
    accessibility: dict[str, bool] = field(default_factory=dict)


@dataclass
class ArtEvent:
    id: int
    title: str
    venue: Venue
    starts: date
    ends: date
    start_time: time
    suitable_for_children: bool = False
    minimum_age: int = 0
    description: str = ""
    prices: list[Price] = field(default_factory=list)
    ticket_link: str | None = None
    published: bool = True

    def lowest_price(self) -> str:
        """BR-03: price of the cheapest ticket type; a free ticket is shown as "Free"."""
        if not self.prices:
            return "-"
        return min(self.prices, key=lambda p: p.cents).amount()


@dataclass
class CuratedArticle:
    id: int
    event_id: int
    title: str
    curator: str
    text: str
    audio_available: bool = True
    published: bool = True


@dataclass
class User:
    email: str
    password: str
    role: str = MEMBER


@dataclass
class SubPublication:
    """Aggregate root of the Community context: it enforces BR-13, BR-17 and BR-18."""
    id: int
    article_id: int
    author: str
    text: str
    submitted_at: datetime
    status: str = PENDING
    rejection_reason: str | None = None
    reviewed_by: str | None = None
    reviewed_at: datetime | None = None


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
        self.venues: dict[str, Venue] = {}
        self.events: dict[int, ArtEvent] = {}
        self.articles: dict[int, CuratedArticle] = {}
        self.users: dict[str, User] = {}
        self.subpublications: dict[int, SubPublication] = {}
        self.domain_events: list[tuple[str, int]] = []
        self._ids = count(1)

    # ===== Event Catalogue ================================================
    def venue(self, name: str) -> Venue:
        return self.venues.setdefault(name, Venue(name))

    def publish_event(self, **data) -> ArtEvent:
        event = ArtEvent(id=next(self._ids), **data)
        self.events[event.id] = event
        self.domain_events.append(("ArtEventPublished", event.id))
        return event

    def find_event(self, title: str) -> ArtEvent:
        return next(e for e in self.events.values() if e.title == title)

    def weekend(self) -> tuple[date, date]:
        """BR-04: the next Saturday and Sunday; on a Saturday, that Saturday and
        the next day; on a Sunday, only that Sunday."""
        weekday = self.today.weekday()  # Monday = 0 ... Sunday = 6
        if weekday == 6:
            return self.today, self.today
        saturday = self.today + timedelta(days=(5 - weekday) % 7)
        return saturday, saturday + timedelta(days=1)

    def list_events(self, this_weekend: bool = False, children: bool = False) -> list[ArtEvent]:
        """UC-01 steps 1 and 2: BR-01, BR-02, BR-04, BR-05, BR-06."""
        events = [e for e in self.events.values() if e.published and e.ends >= self.today]
        if this_weekend:
            first, last = self.weekend()
            events = [e for e in events if e.starts <= last and e.ends >= first]
        if children:
            events = [e for e in events if e.suitable_for_children]
        return sorted(events, key=lambda e: (e.starts, e.start_time))

    def event_page(self, event_id: int) -> dict:
        """UC-01 step 3: practical information first, then prices, then accessibility."""
        event = self.events.get(event_id)
        if event is None or not event.published or event.ends < self.today:
            raise ArtiminiumError(EVENT_UNAVAILABLE)
        options = [TICKET_BUTTON] if event.ticket_link else []
        if self.article_for(event.id):
            options.append(READ_ARTICLE)  # BR-20
        return {
            "practical information": [event.starts, event.start_time, event.venue.name,
                                      event.minimum_age, event.description],  # BR-07
            "prices": self.price_lines(event),
            "accessibility": self.accessibility(event.venue),
            "options": options,
        }

    @staticmethod
    def price_lines(event: ArtEvent) -> list[str]:
        """BR-08 and exception 3c."""
        if not event.prices:
            return [PRICES_UNAVAILABLE]
        return [f"{p.ticket_type}: {p.amount()} ({p.covers})" for p in event.prices]

    @staticmethod
    def accessibility(venue: Venue) -> dict[str, str]:
        """BR-09 and exception 3d: Yes, No or Unknown, never blank."""
        shown = {}
        for condition in ACCESSIBILITY_CONDITIONS:
            value = venue.accessibility.get(condition)
            shown[condition] = "Unknown" if value is None else ("Yes" if value else "No")
        return shown

    def go_to_ticket_site(self, event_id: int) -> dict:
        """UC-01 extension 4c, BR-10: Artiminium only opens the venue's site."""
        event = self.events[event_id]
        return {"label": TICKET_BUTTON, "opens": event.ticket_link, "new page": True}

    # ===== Curated articles (Event Catalogue) =============================
    def publish_article(self, event_id: int, **data) -> CuratedArticle:
        article = CuratedArticle(id=next(self._ids), event_id=event_id, **data)
        self.articles[article.id] = article
        self.domain_events.append(("CuratedArticlePublished", article.id))
        return article

    def article_for(self, event_id: int) -> CuratedArticle | None:
        return next((a for a in self.articles.values()
                     if a.event_id == event_id and a.published), None)

    def read_article(self, article_id: int) -> dict:
        """UC-04 step 1: BR-14, BR-21, BR-22 and exception 1c."""
        article = self.articles[article_id]
        if not article.published:
            raise ArtiminiumError(ARTICLE_UNAVAILABLE)
        approved = [sp.text for sp in self.visible_subpublications(article_id)]
        return {
            "title": article.title,
            "curator": article.curator,
            "text": article.text,
            "options": [LISTEN, WRITE],
            "sub-publications": approved or [NO_SUBPUBLICATIONS],
        }

    def listen(self, article_id: int) -> AudioPlayer:
        """UC-04 alternative 2a and exception 2c."""
        if not self.articles[article_id].audio_available:
            raise ArtiminiumError(AUDIO_UNAVAILABLE)
        return AudioPlayer(article_id)

    # ===== Identity =========================================================
    def create_account(self, email: str, password: str, role: str = MEMBER) -> User:
        if "@" not in email or not password:
            raise ArtiminiumError(INVALID_ACCOUNT)
        user = User(email, password, role)
        self.users[email] = user
        return user

    # ===== Community ========================================================
    def write_subpublication(self, user: User | None) -> str:
        """UC-02 step 2: BR-11."""
        if user is None:
            raise ArtiminiumError(SIGN_IN)
        return EDITOR_NOTE

    def submit_subpublication(self, user: User | None, article_id: int, text: str,
                              at: datetime | None = None) -> SubPublication:
        """UC-02 step 3: BR-11, BR-12, BR-13."""
        if user is None:
            raise ArtiminiumError(SIGN_IN)
        if not text.strip():
            raise ArtiminiumError(TEXT_REQUIRED)
        sp = SubPublication(next(self._ids), article_id, user.email, text, at or datetime.now())
        self.subpublications[sp.id] = sp
        self.domain_events.append(("SubPublicationSubmitted", sp.id))
        return sp

    def my_subpublications(self, user: User) -> list[tuple[str, str]]:
        """UC-02 step 4: BR-15."""
        return [(sp.text, sp.status) for sp in self.subpublications.values()
                if sp.author == user.email]

    def visible_subpublications(self, article_id: int) -> list[SubPublication]:
        """BR-13 and BR-14: only approved ones, newest first."""
        approved = [sp for sp in self.subpublications.values()
                    if sp.article_id == article_id and sp.status == APPROVED]
        return sorted(approved, key=lambda sp: sp.submitted_at, reverse=True)

    def review_queue(self, curator: User) -> list[SubPublication]:
        """UC-03 step 1: BR-16, BR-19."""
        self._require_curator(curator)
        pending = [sp for sp in self.subpublications.values() if sp.status == PENDING]
        return sorted(pending, key=lambda sp: sp.submitted_at)

    def approve(self, curator: User, sp_id: int, at: datetime | None = None) -> SubPublication:
        """UC-03 step 3."""
        sp = self._decidable(curator, sp_id)
        sp.status, sp.reviewed_by, sp.reviewed_at = APPROVED, curator.email, at or datetime.now()
        self.domain_events.append(("SubPublicationApproved", sp.id))
        return sp

    def reject(self, curator: User, sp_id: int, reason: str,
               at: datetime | None = None) -> SubPublication:
        """UC-03 alternative 3a: BR-17."""
        sp = self._decidable(curator, sp_id)
        if not reason or not reason.strip():
            raise ArtiminiumError(REASON_REQUIRED)
        sp.status, sp.rejection_reason = REJECTED, reason
        sp.reviewed_by, sp.reviewed_at = curator.email, at or datetime.now()
        self.domain_events.append(("SubPublicationRejected", sp.id))
        return sp

    def _decidable(self, curator: User, sp_id: int) -> SubPublication:
        """BR-18 and BR-19: only curators, and only once."""
        self._require_curator(curator)
        sp = self.subpublications[sp_id]
        if sp.status != PENDING:
            raise ArtiminiumError(ALREADY_REVIEWED)
        return sp

    @staticmethod
    def _require_curator(user: User | None) -> None:
        if user is None or user.role != CURATOR:
            raise ArtiminiumError(NOT_CURATOR)
