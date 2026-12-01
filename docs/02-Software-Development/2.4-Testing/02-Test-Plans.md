# Test Plans

A __test plan__ is a table showing what you will enter into a program and what you expect it to do.

After running each test, you add what actually happened.

Plan your tests **before writing the code**, once you know what the program must do. This helps you think about the right answers before you start programming. Add or adjust tests if the requirements change.

| Term | What it means |
|---|---|
| **Test data** | The values you use to check the program. |
| **Expected result** | What the program should do. Work this out before running the test. |
| **Actual result** | What the program really does when you run the test. |
| **Pass or fail** | Whether the actual result matches the expected result. |

A **final** test plan checks the finished program. **Comprehensive** means that it checks everything the program is required to do, using enough different tests to find likely mistakes.

## What Should You Test?

Start with the **functional requirements** from [analysis](../2.1-Analysis/05-worked-example.md#functional-requirements). These describe what the program must do.

Suppose a program must:

1. Accept a whole-number mark from `0` to `100`. If the entry is not allowed, show an error message and ask again.
2. Decide whether the mark is a pass. A mark of `50` or above is a pass.
3. Display the mark and either `Pass` or `Not yet passed`.

Your tests need to check **all three requirements**. Checking only that the program accepts a mark would miss mistakes in the pass decision or the displayed result.

## Testing the Parts and the Whole Program

When a program uses functions or procedures, check each one on its own first. This makes it easier to find which part contains a mistake.

For the mark-checking program, suppose a function called `get_result(mark)` returns either `Pass` or `Not yet passed`.

| What are you testing? | What would you check? |
|---|---|
| **The function on its own** | Give `get_result` a mark of `49`, `50`, and `51`. Check that it returns the correct message for each one. |
| **The parts working together** | Enter `50` through the main program. Check that this mark is passed to the function and that the returned message is used in the displayed result. |
| **The whole program** | Enter an incorrect value, then a correct mark. Check that the program asks again, makes the right pass decision, and displays the correct mark and message. |

A function could return the right answer while the main program displays an old value or the wrong message. That is why you need to check the parts **working together**, as well as separately.
