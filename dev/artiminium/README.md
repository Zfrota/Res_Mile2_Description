# Artiminium: executable requirements (BDD)

Executable BDD scenarios for the four use cases of Deliverable 2, written with
[behave](https://behave.readthedocs.io/en/stable/) following the RS2026 BDD tutorial.

## Run

```
pip install behave
cd dev/artiminium
behave
```

Expected result: `4 features passed, 26 scenarios passed, 212 steps passed`.
Run one use case with its tag, for example `behave --tags=@UC-04`, or one kind of
flow with `--tags=@exception`.

## Structure

```
dev/artiminium/
├── artiminium.py                     central data model (whole application state)
└── features/
    ├── environment.py                fresh model before every scenario
    ├── choose_event.feature          UC-01 Choose a Family Event for the Weekend
    ├── read_article.feature          UC-02 Read a Curated Article
    ├── submit_subpublication.feature UC-03 Submit a Sub-publication
    ├── review_subpublication.feature UC-04 Review a Sub-publication
    └── steps/
        ├── steps_common.py           dates, events, articles, users, messages
        ├── steps_choose_event.py     UC-01
        ├── steps_read_article.py     UC-02
        └── steps_subpublication.py   UC-03 and UC-04
```

Every scenario is tagged with its use case (`@UC-01` ... `@UC-04`) and its kind of
flow (`@main`, `@alternative`, `@exception`, `@business-rule`), and its name gives the
step or extension number of the use case it tests.

## Assumptions

- The whole state lives in one class, `Artiminium`, kept in memory. There is no
  database, user interface or network: the scenarios test behaviour, not technology.
- "Today" is set by each scenario, so date rules such as "This weekend" (UC-01 BR-02)
  can be tested with fixed dates.
- Exceptions caused by the network or the device (connection lost, file cannot be
  opened) are not modelled; they belong to the user interface, not to the domain.
- Buying tickets happens on the venue's ticket site and is outside the scope: the
  model only records that the site is opened in a new page (UC-01 step 14).
- Sign-in is simplified: a signed-in user is the `User` object passed to each method.
- Audio is simulated by a player with a play state and a position in seconds.
