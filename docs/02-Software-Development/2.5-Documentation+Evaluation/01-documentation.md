# Documentation

!!! info "What you need to know"

    Explain how documentation helps people use, test and maintain software. Describe how documentation can be produced and updated during development.

Documentation records information about the software for the people who use it or work on it. Write it as the project develops and update it when the requirements, design or behaviour change.

## What to document

| Documentation | Who uses it and why | Stockroom example |
|---|---|---|
| Requirements and design | Developers use them to understand what to build and how the solution is organised. | The requirements say that products with stock **below** the threshold appear in the report. The design shows which module selects them. |
| Code comments | Developers use them to understand decisions that affect how the program works. | A comment explains why products with stock exactly equal to the threshold stay off the report. |
| Test plan and results | Testers use them to repeat checks and record what happened. | With a threshold of 5, the plan expects a product with 4 units to appear and one with 5 units to stay off the report. |
| User instructions | Staff use them to complete tasks and understand the results. | A short guide explains how to enter the threshold and what “No products to reorder” means. |

## Documentation in iterative and agile development

In an **iterative** approach, a detailed specification gives the project a starting point. Design records, code comments and test plans are developed as the project progresses and revised when earlier stages are revisited.

In an **agile** approach, a team produces the documentation it needs to support the current work. For example, if feedback changes the reorder rule during a sprint, the team updates the relevant requirement, test and user instructions.


