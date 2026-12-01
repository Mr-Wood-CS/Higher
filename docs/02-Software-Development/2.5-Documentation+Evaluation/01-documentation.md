# Documentation

!!! info "What you need to know"

    Explain how documentation helps people use, test and maintain software. Describe how documentation can be produced and updated during development.

Documentation records information about the software for the people who use it or work on it. Write it as the project develops and update it when the requirements, design or behaviour change.

## What to document

A school uses a program to track consent for trips. Staff record each pupil’s response and use the program to find out which forms are still due.

| Documentation | Who uses it and why | School trip consent tracker |
|---|---|---|
| Requirements and design | Developers use them to plan what to build and how to organise the solution. | The requirements say that staff can record consent and list forms still due. The design identifies the module that builds that list. |
| Code comments | Developers use them to understand decisions in the code. | A comment explains that both consent and refusal count as completed responses. The report lists only pupils whose response is pending. |
| Test plan and results | Testers use them to repeat checks and record what happened. | With one pending response and one refusal, the expected report contains only the pupil with the pending response. The tester records the actual result after running the test. |
| User instructions | Staff use them to complete tasks and interpret results. | A short guide shows staff how to find a pupil, save a response and generate the list of forms still due. |

## Documentation in iterative and agile development

In an **iterative** approach, a detailed specification gives the project a starting point. Design records, code comments and test plans are developed as the project progresses and revised when earlier stages are revisited.

In an **agile** approach, a team produces the documentation it needs to support the current work. For example, if staff ask to see each pupil’s class on the list of forms still due, the team updates the relevant requirement, test and user instructions during the sprint.
