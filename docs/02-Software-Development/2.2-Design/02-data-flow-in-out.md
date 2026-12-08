# Data Flow In and Out

!!! info "What you need to know"

    You must be able to show **the data flow** in a Higher design. This means identifying the data each module receives and the data it passes back.

    [Higher Computing Science course specification, Software design and development](https://www.sqa.org.uk/files_ccc/h-course-spec-computing-science.pdf#page=8)

## Key terms

Think of the main program as the part that calls each module in turn. A **module** does one job, such as calculating an average. Read its data-flow labels from the module’s point of view.

| Term | What it means | Example |
|---|---|---|
| **Data flow** | The movement of values between parts of a program. | The main program supplies scores to a calculation module and gets an average back. |
| **`IN`** | Data the module receives. | The calculation module receives the `scores` array. |
| **`OUT`** | Data the module passes back. | The calculation module passes back `average`. |
| **`IN/OUT`** | The same data goes in and comes back with updated contents. | A correction module receives `scores`, changes one score and passes back the updated array. |
| **Local variable** | A variable used inside the module that defines it. | A loop counter used to work through the scores stays inside the calculation module. It needs no data-flow label. |

## Rules for showing data flow

For each module, ask two questions. What values does the main program supply when it calls the module? What values does the module make available to the main program afterwards?

| Situation | What to show | Example |
|---|---|---|
| The module reads from a file or keyboard. | Reading is an action inside the module. Show `OUT` for any values it passes back after reading. | `Load scores (OUT: scores)` reads the scores from a file and passes the array back. If the main program supplies a filename, that filename is `IN`. |
| The module displays a value or writes it to a file. | Displaying or writing is an action inside the module. Show `IN` for any values supplied by the main program. Use `OUT` only for values the module passes back. | `Display average (IN: average)` receives the average and displays it. It passes nothing back. |
| The module calculates a result for the main program. | List the supplied data as `IN` and the result passed back as `OUT`. | `Calculate average (IN: scores  OUT: average)` |
| The module receives data, updates it and passes it back. | Show the same data under both `IN` and `OUT`, or use `IN/OUT`. | A module that corrects an array lists `scores` in both directions. |
| The module uses a temporary value internally. | Leave it out of the data-flow labels. | A loop counter used only inside `Calculate average` is local to that module. |

Label each direction with the name of the value being passed, such as `scores` or `average`. Put actions such as opening a file, reading a record or displaying a result in the module’s refinements.

## Worked example · Calculate and display an average

The program reads scores from a file, calculates their average and displays it. Each module’s data flow is shown beside its top-level step.

```text
1  Load scores          (OUT: scores)
2  Calculate average    (IN: scores  OUT: average)
3  Display average      (IN: average)
```

The same value can be `OUT` of one module and `IN` to the next. Follow `average` from step 2 back to the main program, then into step 3.

![The main program passes scores to Calculate average. Calculate average passes average back to the main program.](../Images/data-flow-in-out.png)

## Worked example · Correct a score

Suppose the main program already knows the position of an incorrect score and its replacement value. It supplies these along with the `scores` array. The module changes the score at that position and passes back the array.

```text
Correct a score    (IN: scores, score position, replacement score
                    OUT: scores)
```

![The main program passes scores to Correct a score. Correct a score passes the updated scores back to the main program.](../Images/data-flow-in-out-update.png)

Here, “updated scores” in the diagram means the new contents of `scores`. Use the actual variable name `scores` in both directions. The position and replacement score are `IN` because the module uses them to make the change. Only the array is passed back.
