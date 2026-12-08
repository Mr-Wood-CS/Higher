# Pseudocode

!!! info "What you need to know"
    
    You must be able to:

    > Read, write and implement efficient pseudocode designs for Higher problems. 
    
    > Show the top-level design, the data flow between modules and refinements where needed.

## Worked example

A file contains 20 pupil **records**. 

Each record holds one pupil’s name, prelim mark out of 100 and coursework mark out of 50. 

The program calculates each pupil’s overall percentage and displays the highest percentage with the pupil’s name. 

If pupils tie, it displays the first of them in file order.

### Reading the design

The program stores names, marks and percentages in **parallel one-dimensional arrays**. The same **index** (position number) identifies the same pupil in each array. Read the parentheses according to where they appear.

| Where it appears | What it means |
|---|---|
| `percentage()` beside a top-level step | The whole array passes into or out of that module. |
| `percentage()` inside a loop | The element for the pupil currently being processed. |
| `percentage(top position)` | The element at the position stored in `top position`. |

Read the data flow from the module’s point of view. Use `IN` for data it receives and `OUT` for data it passes back. Show both directions if the module receives a value and passes it back after updating it.

The file-reading module passes back the arrays it fills. The display module receives data as `IN` and uses it to write to the screen. It has no `OUT` because it passes no value back to the main program.

### Top-level design, data flow and refinements

![Higher pseudocode worked example showing four modules, their data flow and numbered refinements](../Images/higher-pseudocode-worked-example.png)

### How the program finds the top pupil

**Step 1 loads the results.** The program reads the file in order. Ben is the second pupil in the file, so his name, prelim mark of 75 and coursework mark of 45 all go at position 2 in their respective arrays.

**Step 2 calculates each pupil’s percentage.** Line `2.2` runs once for each pupil. Ben’s marks add up to 120 out of 150. The program works out `120 ÷ 150 × 100`, which is equivalent to `120 ÷ 1.5`, and stores 80 in `percentage(2)`.

**Step 3 finds the position of the highest percentage.** The program starts with Aisha at position 1, whose percentage is 72. Ben’s 80 is higher, so line `3.4` changes `top position` to 2. Cara also scores 80 and Dani scores 76, so the position stays at 2. The program checks the remaining pupils in the same way. It updates the position only when it finds a higher percentage, so the first pupil in file order wins a tie.

**Step 4 displays the result.** If no later pupil scores above 80, step 3 passes back position 2. The display module uses it to look up `pupil name(2)` and `percentage(2)`. The screen displays **Top pupil is Ben with 80 percent**.