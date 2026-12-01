# Evaluation

!!! info "What you need to know"

    Describe and apply the five Higher evaluation criteria. Support your judgements with evidence from the requirements, the program or its tests.

**Evaluation** uses evidence to judge how well a solution meets its requirements and how well it has been implemented. Test results show what happened when the program ran. In an evaluation, explain what those results reveal about the software.

## The five Higher criteria

| Criterion | What to look for |
|---|---|
| **Fitness for purpose** | Check the completed software against the original requirements. Identify requirements it meets and any it only partly meets or misses. |
| **Efficient use of coding constructs** | Look at how well the data structures, loops, decisions and subprograms suit the work being done. Explain how a specific choice avoids unnecessary work or handles the data effectively. |
| **Usability** | Consider how easily the intended user can operate the software. Look at the wording of prompts, the layout of results and any help provided. |
| **Maintainability** | Consider how easily a developer could understand and change the code. Look for meaningful names, helpful comments, consistent indentation and well-defined modules. |
| **Robustness** | Check how the software handles invalid input or unexpected conditions. Use test results to show whether it recovers safely or fails. |

## Worked example

A swimming pool uses a program to book group lessons. Reception staff choose a lesson and enter the swimmer’s name. The program must accept bookings only when a place is available and show the lesson time on the confirmation.

- **Fitness for purpose.** A test booked the last available place, and a second attempt was refused. The availability requirement was met. The confirmation showed the swimmer’s name but omitted the lesson time, so that requirement was only partly met.
- **Efficient use of coding constructs.** The program stores the lesson time, capacity and booking count together in a record. Once staff choose a lesson, the program compares its booking count with its capacity. It can check availability without counting every booking again.
- **Usability.** The lesson list shows the day, time and number of free places together. Staff can find an available lesson before entering the swimmer’s details.
- **Maintainability.** The capacity comparison is in the `hasFreePlace` function. If the pool starts reserving one place per lesson for walk-ins, a developer can change the availability rule in that function.
- **Robustness.** Entering a lesson number outside the displayed range caused the program to stop. Checking the range before accessing the selected record would let the program show an error and ask for the number again.

When writing an evaluation, name the feature or test you are discussing, give the evidence and explain its effect. If you find a shortcoming, describe a change that would address it.

