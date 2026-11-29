# Artiminium: Milestone 2 (Description)

Requirements and Software Specification, DEI, University of Coimbra, 2026-2027.

The Milestone 2 report (story map, use cases, BDD scenarios and domain model) is
written in the team's online Typst project. This repository holds the parts that
are not the report:

| Path | Contents |
|---|---|
| `dev/artiminium/` | Executable BDD scenarios (behave) for use cases UC-01 to UC-04, with the central data model. See its [README](dev/artiminium/README.md). |
| `Use_Case_Template.txt` | The template the use cases were written with. |
| `RES-M1-AlexandreFaustino_AndreMelo_JoseFrota.pdf` | The Milestone 1 report, which this milestone builds on. |
| `RES-M2-AlexandreFaustino_AndreMelo_JoseFrota.pdf` | The Milestone 2 report, which this milestone is about. |

## Run the scenarios

```
pip install behave
cd dev/artiminium
behave
```
