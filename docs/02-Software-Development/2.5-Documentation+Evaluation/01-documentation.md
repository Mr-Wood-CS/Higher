# Documentation

!!! info "What you need to know"

    Explain how documentation helps people use, test and maintain software. Describe how documentation can be produced and updated during development.

Documentation records information about the software for the people who use it or work on it. Write it as the project develops and update it when the requirements, design or behaviour change.

## What to document

| Documentation | Who uses it and why | Swimming lesson booking example |
|---|---|---|
| Requirements and design | Developers use them to understand what to build and how the solution is organised. | The requirements say that a booking is accepted only when the chosen lesson has a free place. The design shows which module checks availability. |
| Code comments | Developers use them to understand decisions that affect how the program works. | A comment explains why the program updates the number of free places only after saving the booking. |
| Test plan and results | Testers use them to repeat checks and record what happened. | The plan checks that booking the last free place succeeds and that a second booking for the same lesson is refused. |
| User instructions | Staff use them to complete tasks and understand the results. | A short guide shows reception staff how to choose a lesson, enter a swimmer’s name and confirm the booking. |

## Documentation in iterative and agile development

In an **iterative** approach, a detailed specification gives the project a starting point. Design records, code comments and test plans are developed as the project progresses and revised when earlier stages are revisited.

In an **agile** approach, a team produces the documentation it needs to support the current work. For example, if feedback changes the confirmation screen to show the lesson time during a sprint, the team updates the relevant requirement, test and user instructions.

[Higher Computing Science course specification, Appendix 1](https://www.sqa.org.uk/sqa/files_ccc/h-course-spec-computing-science.pdf#page=68)
