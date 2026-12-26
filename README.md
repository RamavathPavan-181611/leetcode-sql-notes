# LeetCode SQL Notes (`leetcode-sql-notes`)

A personal revision repository for **accepted MySQL solutions** from LeetCode, paired with concise notes and optional local test fixtures. Managed and pushed via **VS Code Git**.

## Workflow
1. Solve the problem on LeetCode until all test cases pass.
2. Create a problem folder under its **primary** bucket (e.g., `05-window-functions/0184-department-highest-salary/`).
3. Add:
   - `solution.sql` — accepted MySQL query
   - `notes.md` — core pattern, why it works, edge cases (`NULL`s, ties, duplicates), and secondary tags
   - `sample.sql` *(optional)* — local DDL/DML rows to test in MySQL Workbench or CLI
4. Stage, commit, and push in VS Code (**Source Control** → Stage → Commit → Sync).

## Repository Structure

| Folder | Scope & Examples |
| :--- | :--- |
| `01-filtering-nulls-conditional/` | `WHERE`, `NULL` safety, `COALESCE`, `CASE WHEN`, `NOT EXISTS` vs `NOT IN` |
| `02-joins-self-joins/` | `INNER`/`LEFT` joins, self-joins, hierarchical comparisons, join fan-out traps |
| `03-grouping-aggregation-pivoting/` | `GROUP BY`, `HAVING`, conditional aggregation (`SUM(CASE WHEN ...)`), top-N per group |
| `04-ctes-subqueries/` | CTEs, correlated/scalar subqueries, breaking multi-step logic into readable stages |
| `05-window-functions/` | `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, `LAG()`/`LEAD()`, frame clauses |
| `06-date-time-logic/` | Date diffs, intervals, rolling windows, consecutive-day / activity checks |
| `07-strings-set-operations/` | String parsing, `GROUP_CONCAT`, regex/JSON helpers, `UNION` / `UNION ALL` |
| `08-dml-data-hygiene/` | `DELETE`, `UPDATE`, deduplication patterns, upsert/constraint notes |
| `09-advanced-multi-stage/` | Streaks/islands, medians, cohort/retention queries, graph/adjacency problems |

## Conventions
- **Folder naming:** `<4-digit-padded-id>-<kebab-case-slug>` (e.g., `0184-department-highest-salary`).
- **Primary bucket + tags:** Pick one folder for the main bottleneck; list secondary techniques in `notes.md` (e.g., `Tags: window, self-join, date-diff`).
- **Commit messages:** `feat(<bucket>): add <id>. <Title>` or `revise(<bucket>): <id>. <short takeaway>`.
