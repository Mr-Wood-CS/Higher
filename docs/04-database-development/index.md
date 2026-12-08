# Database Design and Development

Higher entity-relationship diagrams (ERDs) cover **three or more entities**. At Higher you write, run, read and explain SQL using **pre-populated relational databases with three or more linked tables**.

## Higher specification criteria

| Phase | Criterion | What you should be able to do |
| --- | --- | --- |
| Analysis | [End-user requirements](1.1-End-User-Requirements.md) | Identify what the users need to do with the database. |
| Analysis | [Functional requirements](1.2-Functional-Requirements.md) | Identify what the database must store and do to meet those needs. |
| Design | [Entity relationship diagrams](2.1a-Entity-Relationship-Diagrams.md) | Describe and draw ERDs with three or more entities. Show entity names, attributes, relationship names and cardinality (one-to-one, one-to-many and many-to-many). |
| Design | [Entity-occurrence diagrams](2.1b-Entity-Occurrence-Diagrams.md) | Describe and illustrate how specific instances of entities are linked. |
| Design | [Compound keys](2.2-Primary-Foreign-and-Compound-Keys.md#compound-keys) | Describe and illustrate how two or more fields together identify a record. |
| Design | [Data dictionaries](2.5-Data-Dictionary.md) | Describe and produce a data dictionary for three or more entities. Include entity and attribute names, primary and foreign keys, attribute types (text, number, date, time and Boolean), attribute sizes and validation (presence, restricted choice, field length and range). |
| Design | [Query design](2.4-Query-Design.md) | Design a query by specifying its source tables or queries, fields, search criteria, sort order, calculations and grouping. |
| Implementation | [SELECT](3.5-SQL-Three-Table-Select.md) and [UPDATE, INSERT and DELETE](3.4-SQL-Update-Operations.md) | Describe, exemplify and use these SQL statements with pre-populated relational databases that have three or more linked tables. Read and explain what the SQL does. |
| Implementation | [Filtering, grouping and sorting](3.5-SQL-Three-Table-Select.md) | Use `WHERE` to filter records, `GROUP BY` to group them and `ORDER BY` to sort the results. |
| Implementation | [Wildcards](3.1-SQL-Wildcards.md) | Use wildcard patterns to search text. |
| Implementation | [Aggregate functions](3.2-SQL-Aggregate-Functions.md) | Use `MIN`, `MAX`, `AVG`, `SUM` and `COUNT`. |
| Implementation | [Computed values and aliases](3.3-SQL-Values-&-Aliases.md) | Calculate values in a query and give result columns meaningful headings. |
| Testing | [Testing SQL](4.1-Testing.md) | Describe and illustrate how to test that SQL operations work correctly. |
| Evaluation | [Evaluating the solution](5.1-Evaluation.md) | Evaluate the solution for fitness for purpose and accuracy of output. |

[Higher Computing Science course specification, printed pages 9–10](https://www.sqa.org.uk/sqa/files_ccc/h-course-spec-computing-science.pdf#page=12)

!!! warning "Note"

    The worked examples use the same youth-club records throughout.
