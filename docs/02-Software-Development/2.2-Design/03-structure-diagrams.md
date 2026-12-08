# Structure Diagrams

!!! info "What you need to know"

    You must be able to read, create and implement designs using structure diagrams. Show the top-level design, the data flow between modules and refinements where needed.

## Worked example

A school stockroom keeps a file of products. Each record holds a product code, name and current stock level. A member of staff enters a reorder threshold. The program reports every product whose stock level is **below** that threshold.

### Reading the design

The top box names the whole task. The four boxes beneath it show the **top-level modules**. The connecting lines show how the task is broken down. The labels beneath each module show its data flow. See [Data Flow In and Out](02-data-flow-in-out.md) for more examples.

| Label | Meaning |
|---|---|
| `IN` | Data passed into the module. |
| `OUT` | Data passed back by the module. |

The selection module receives an array of product records from step 1 and a reorder threshold from step 2. Its refinements appear below the top-level design.

### Top-level design, data flow and refinements

![Stock reorder structure diagram with four modules, their IN and OUT data flow, and refinements for selecting products](../Images/structure-diagram-stock-reorder.png)

### How the program builds the reorder report

**Step 1 loads the stock records.** The module reads the file into an array of records. One record might contain the code `C014`, the name `HDMI cable` and a stock level of 3.

**Step 2 gets the reorder threshold.** A member of staff enters 5. The module passes the threshold back to the main program, which supplies it to the selection module along with the stock records.

**Step 3 selects the products to reorder.** The module starts with an empty list and checks each record. The HDMI cable has 3 units, so its record goes on the list. A USB hub with exactly 5 units stays off the list because the rule checks for stock strictly below the threshold. The module passes back the selected records.

**Step 4 displays the report.** The display module shows the code, name and stock level for each selected product. For the HDMI cable it displays **C014 | HDMI cable | 3 in stock**. If the list is empty, it displays **No products to reorder**.
