# LeetCode SQL Notes (`leetcode-sql-notes`)

A personal revision repository for **accepted MySQL solutions** from LeetCode, paired with concise notes and optional local test fixtures. Managed and pushed via **VS Code Git**.

## Workflow

1. Solve the problem on LeetCode until all test cases pass.
2. Create a problem folder under its **primary** bucket (e.g., `05-window-functions/0184-department-highest-salary/`).
3. Add:
   - `solution.sql` — accepted MySQL query
   - `notes.md` — core pattern, why it works, edge cases (`NULL`s, ties, duplicates), and secondary tags
   - `sample.sql` _(optional)_ — local DDL/DML rows to test in MySQL Workbench or CLI
4. Stage, commit, and push in VS Code (**Source Control** → Stage → Commit → Sync).

## Repository Structure

| Folder                              | Scope & Examples                                                                      |
| :---------------------------------- | :------------------------------------------------------------------------------------ |
| `01-filtering-nulls-conditional/`   | `WHERE`, `NULL` safety, `COALESCE`, `CASE WHEN`, `NOT EXISTS` vs `NOT IN`             |
| `02-joins-self-joins/`              | `INNER`/`LEFT` joins, self-joins, hierarchical comparisons, join fan-out traps        |
| `03-grouping-aggregation-pivoting/` | `GROUP BY`, `HAVING`, conditional aggregation (`SUM(CASE WHEN ...)`), top-N per group |
| `04-ctes-subqueries/`               | CTEs, correlated/scalar subqueries, breaking multi-step logic into readable stages    |
| `05-window-functions/`              | `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, `LAG()`/`LEAD()`, frame clauses             |
| `06-date-time-logic/`               | Date diffs, intervals, rolling windows, consecutive-day / activity checks             |
| `07-strings-set-operations/`        | String parsing, `GROUP_CONCAT`, regex/JSON helpers, `UNION` / `UNION ALL`             |
| `08-dml-data-hygiene/`              | `DELETE`, `UPDATE`, deduplication patterns, upsert/constraint notes                   |
| `09-advanced-multi-stage/`          | Streaks/islands, medians, cohort/retention queries, graph/adjacency problems          |

## Conventions

- **Folder naming:** `<4-digit-padded-id>-<kebab-case-slug>` (e.g., `0184-department-highest-salary`).
- **Primary bucket + tags:** Pick one folder for the main bottleneck; list secondary techniques in `notes.md` (e.g., `Tags: window, self-join, date-diff`).
- **Commit messages:** `feat(<bucket>): add <id>. <Title>` or `revise(<bucket>): <id>. <short takeaway>`.

## Problem Index

Source: [LeetCode problem list](https://leetcode.com/problem-list/m8baczxh/) (77 problems). Click a problem name to open it on LeetCode, or **Open** to jump to the solution folder. ⬜ shows the folder name to use once solved.

| Bucket                                                                  | Solved      |
| :---------------------------------------------------------------------- | :---------- |
| [`01-filtering-nulls-conditional`](#01-filtering-nulls-conditional)     | 4 / 9       |
| [`02-joins-self-joins`](#02-joins-self-joins)                           | 4 / 12      |
| [`03-grouping-aggregation-pivoting`](#03-grouping-aggregation-pivoting) | 4 / 20      |
| [`04-ctes-subqueries`](#04-ctes-subqueries)                             | 1 / 8       |
| [`05-window-functions`](#05-window-functions)                           | 1 / 6       |
| [`06-date-time-logic`](#06-date-time-logic)                             | 1 / 5       |
| [`07-strings-set-operations`](#07-strings-set-operations)               | 1 / 10      |
| [`08-dml-data-hygiene`](#08-dml-data-hygiene)                           | 2 / 2       |
| [`09-advanced-multi-stage`](#09-advanced-multi-stage)                   | 0 / 5       |
| **Total**                                                               | **18 / 77** |

### 01-filtering-nulls-conditional

|    # | Problem (LeetCode)                                                                                | Difficulty | Solution                                                                   |
| ---: | :------------------------------------------------------------------------------------------------ | :--------- | :------------------------------------------------------------------------- |
|  584 | [Find Customer Referee](https://leetcode.com/problems/find-customer-referee/)                     | Easy       | [✅ Open](./01-filtering-nulls-conditional/584-find-customer-referee_fix/) |
|  595 | [Big Countries](https://leetcode.com/problems/big-countries/)                                     | Easy       | [✅ Open](./01-filtering-nulls-conditional/595-big-countries_fix/)         |
|  608 | [Tree Node](https://leetcode.com/problems/tree-node/)                                             | Medium     | [✅ Open](./01-filtering-nulls-conditional/608-tree-node_fix/)             |
|  610 | [Triangle Judgement](https://leetcode.com/problems/triangle-judgement/)                           | Easy       | [✅ Open](./01-filtering-nulls-conditional/610-triangle-judgement/)        |
|  620 | [Not Boring Movies](https://leetcode.com/problems/not-boring-movies/)                             | Easy       | ⬜ `0620-not-boring-movies`                                                |
|  626 | [Exchange Seats](https://leetcode.com/problems/exchange-seats/)                                   | Medium     | ⬜ `0626-exchange-seats`                                                   |
| 1148 | [Article Views I](https://leetcode.com/problems/article-views-i/)                                 | Easy       | ⬜ `1148-article-views-i`                                                  |
| 1757 | [Recyclable and Low Fat Products](https://leetcode.com/problems/recyclable-and-low-fat-products/) | Easy       | ⬜ `1757-recyclable-and-low-fat-products`                                  |
| 1873 | [Calculate Special Bonus](https://leetcode.com/problems/calculate-special-bonus/)                 | Easy       | ⬜ `1873-calculate-special-bonus`                                          |

[⬆ Back to index](#problem-index)

### 02-joins-self-joins

|    # | Problem (LeetCode)                                                                                                                              | Difficulty | Solution                                                                         |
| ---: | :---------------------------------------------------------------------------------------------------------------------------------------------- | :--------- | :------------------------------------------------------------------------------- |
|  175 | [Combine Two Tables](https://leetcode.com/problems/combine-two-tables/)                                                                         | Easy       | [✅ Open](./02-joins-self-joins/175-combine-two-tables/)                         |
|  181 | [Employees Earning More Than Their Managers](https://leetcode.com/problems/employees-earning-more-than-their-managers/)                         | Easy       | [✅ Open](./02-joins-self-joins/181-employees-earning-more-than-their-managers/) |
|  183 | [Customers Who Never Order](https://leetcode.com/problems/customers-who-never-order/)                                                           | Easy       | [✅ Open](./02-joins-self-joins/183-customers-who-never-order/)                  |
|  577 | [Employee Bonus](https://leetcode.com/problems/employee-bonus/)                                                                                 | Easy       | [✅ Open](./02-joins-self-joins/577-employee-bonus/)                             |
| 1068 | [Product Sales Analysis I](https://leetcode.com/problems/product-sales-analysis-i/)                                                             | Easy       | ⬜ `1068-product-sales-analysis-i`                                               |
| 1158 | [Market Analysis I](https://leetcode.com/problems/market-analysis-i/)                                                                           | Medium     | ⬜ `1158-market-analysis-i`                                                      |
| 1280 | [Students and Examinations](https://leetcode.com/problems/students-and-examinations/)                                                           | Easy       | ⬜ `1280-students-and-examinations`                                              |
| 1378 | [Replace Employee ID With The Unique Identifier](https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/)                 | Easy       | ⬜ `1378-replace-employee-id-with-the-unique-identifier`                         |
| 1407 | [Top Travellers](https://leetcode.com/problems/top-travellers/)                                                                                 | Easy       | ⬜ `1407-top-travellers`                                                         |
| 1581 | [Customer Who Visited but Did Not Make Any Transactions](https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/) | Easy       | ⬜ `1581-customer-who-visited-but-did-not-make-any-transactions`                 |
| 1661 | [Average Time of Process per Machine](https://leetcode.com/problems/average-time-of-process-per-machine/)                                       | Easy       | ⬜ `1661-average-time-of-process-per-machine`                                    |
| 1731 | [The Number of Employees Which Report to Each Employee](https://leetcode.com/problems/the-number-of-employees-which-report-to-each-employee/)   | Easy       | ⬜ `1731-the-number-of-employees-which-report-to-each-employee`                  |

[⬆ Back to index](#problem-index)

### 03-grouping-aggregation-pivoting

|    # | Problem (LeetCode)                                                                                                                                  | Difficulty | Solution                                                                                         |
| ---: | :-------------------------------------------------------------------------------------------------------------------------------------------------- | :--------- | :----------------------------------------------------------------------------------------------- |
|  182 | [Duplicate Emails](https://leetcode.com/problems/duplicate-emails/)                                                                                 | Easy       | [✅ Open](./03-grouping-aggregation-pivoting/182-duplicate-emails/)                              |
|  511 | [Game Play Analysis I](https://leetcode.com/problems/game-play-analysis-i/)                                                                         | Easy       | [✅ Open](./03-grouping-aggregation-pivoting/511-game-play-analysis-i/)                          |
|  570 | [Managers with at Least 5 Direct Reports](https://leetcode.com/problems/managers-with-at-least-5-direct-reports/)                                   | Medium     | [✅ Open](./03-grouping-aggregation-pivoting/570-managers-with-at-least-5-direct-reports/)       |
|  586 | [Customer Placing the Largest Number of Orders](https://leetcode.com/problems/customer-placing-the-largest-number-of-orders/)                       | Easy       | [✅ Open](./03-grouping-aggregation-pivoting/586-customer-placing-the-largest-number-of-orders/) |
|  596 | [Classes With at Least 5 Students](https://leetcode.com/problems/classes-with-at-least-5-students/)                                                 | Easy       | ⬜ `0596-classes-with-at-least-5-students`                                                       |
| 1045 | [Customers Who Bought All Products](https://leetcode.com/problems/customers-who-bought-all-products/)                                               | Medium     | ⬜ `1045-customers-who-bought-all-products`                                                      |
| 1050 | [Actors and Directors Who Cooperated At Least Three Times](https://leetcode.com/problems/actors-and-directors-who-cooperated-at-least-three-times/) | Easy       | ⬜ `1050-actors-and-directors-who-cooperated-at-least-three-times`                               |
| 1075 | [Project Employees I](https://leetcode.com/problems/project-employees-i/)                                                                           | Easy       | ⬜ `1075-project-employees-i`                                                                    |
| 1084 | [Sales Analysis III](https://leetcode.com/problems/sales-analysis-iii/)                                                                             | Easy       | ⬜ `1084-sales-analysis-iii`                                                                     |
| 1179 | [Reformat Department Table](https://leetcode.com/problems/reformat-department-table/)                                                               | Easy       | ⬜ `1179-reformat-department-table`                                                              |
| 1211 | [Queries Quality and Percentage](https://leetcode.com/problems/queries-quality-and-percentage/)                                                     | Easy       | ⬜ `1211-queries-quality-and-percentage`                                                         |
| 1251 | [Average Selling Price](https://leetcode.com/problems/average-selling-price/)                                                                       | Easy       | ⬜ `1251-average-selling-price`                                                                  |
| 1393 | [Capital Gain/Loss](https://leetcode.com/problems/capital-gainloss/)                                                                                | Medium     | ⬜ `1393-capital-gainloss`                                                                       |
| 1587 | [Bank Account Summary II](https://leetcode.com/problems/bank-account-summary-ii/)                                                                   | Easy       | ⬜ `1587-bank-account-summary-ii`                                                                |
| 1633 | [Percentage of Users Attended a Contest](https://leetcode.com/problems/percentage-of-users-attended-a-contest/)                                     | Easy       | ⬜ `1633-percentage-of-users-attended-a-contest`                                                 |
| 1693 | [Daily Leads and Partners](https://leetcode.com/problems/daily-leads-and-partners/)                                                                 | Easy       | ⬜ `1693-daily-leads-and-partners`                                                               |
| 1729 | [Find Followers Count](https://leetcode.com/problems/find-followers-count/)                                                                         | Easy       | ⬜ `1729-find-followers-count`                                                                   |
| 1741 | [Find Total Time Spent by Each Employee](https://leetcode.com/problems/find-total-time-spent-by-each-employee/)                                     | Easy       | ⬜ `1741-find-total-time-spent-by-each-employee`                                                 |
| 1934 | [Confirmation Rate](https://leetcode.com/problems/confirmation-rate/)                                                                               | Medium     | ⬜ `1934-confirmation-rate`                                                                      |
| 2356 | [Number of Unique Subjects Taught by Each Teacher](https://leetcode.com/problems/number-of-unique-subjects-taught-by-each-teacher/)                 | Easy       | ⬜ `2356-number-of-unique-subjects-taught-by-each-teacher`                                       |

[⬆ Back to index](#problem-index)

### 04-ctes-subqueries

|    # | Problem (LeetCode)                                                                                                  | Difficulty | Solution                                                   |
| ---: | :------------------------------------------------------------------------------------------------------------------ | :--------- | :--------------------------------------------------------- |
|  176 | [Second Highest Salary](https://leetcode.com/problems/second-highest-salary/)                                       | Medium     | [✅ Open](./04-ctes-subqueries/176-second-highest-salary/) |
|  177 | [Nth Highest Salary](https://leetcode.com/problems/nth-highest-salary/)                                             | Medium     | ⬜ `0177-nth-highest-salary`                               |
|  607 | [Sales Person](https://leetcode.com/problems/sales-person/)                                                         | Easy       | ⬜ `0607-sales-person`                                     |
|  619 | [Biggest Single Number](https://leetcode.com/problems/biggest-single-number/)                                       | Easy       | ⬜ `0619-biggest-single-number`                            |
| 1070 | [Product Sales Analysis III](https://leetcode.com/problems/product-sales-analysis-iii/)                             | Medium     | ⬜ `1070-product-sales-analysis-iii`                       |
| 1164 | [Product Price at a Given Date](https://leetcode.com/problems/product-price-at-a-given-date/)                       | Medium     | ⬜ `1164-product-price-at-a-given-date`                    |
| 1174 | [Immediate Food Delivery II](https://leetcode.com/problems/immediate-food-delivery-ii/)                             | Medium     | ⬜ `1174-immediate-food-delivery-ii`                       |
| 1978 | [Employees Whose Manager Left the Company](https://leetcode.com/problems/employees-whose-manager-left-the-company/) | Easy       | ⬜ `1978-employees-whose-manager-left-the-company`         |

[⬆ Back to index](#problem-index)

### 05-window-functions

|    # | Problem (LeetCode)                                                                            | Difficulty | Solution                                                         |
| ---: | :-------------------------------------------------------------------------------------------- | :--------- | :--------------------------------------------------------------- |
|  178 | [Rank Scores](https://leetcode.com/problems/rank-scores/)                                     | Medium     | ⬜ `0178-rank-scores`                                            |
|  180 | [Consecutive Numbers](https://leetcode.com/problems/consecutive-numbers/)                     | Medium     | ⬜ `0180-consecutive-numbers`                                    |
|  184 | [Department Highest Salary](https://leetcode.com/problems/department-highest-salary/)         | Medium     | [✅ Open](./05-window-functions/0184-department-highest-salary/) |
|  185 | [Department Top Three Salaries](https://leetcode.com/problems/department-top-three-salaries/) | Hard       | ⬜ `0185-department-top-three-salaries`                          |
| 1204 | [Last Person to Fit in the Bus](https://leetcode.com/problems/last-person-to-fit-in-the-bus/) | Medium     | ⬜ `1204-last-person-to-fit-in-the-bus`                          |
| 1321 | [Restaurant Growth](https://leetcode.com/problems/restaurant-growth/)                         | Medium     | ⬜ `1321-restaurant-growth`                                      |

[⬆ Back to index](#problem-index)

### 06-date-time-logic

|    # | Problem (LeetCode)                                                                                            | Difficulty | Solution                                                |
| ---: | :------------------------------------------------------------------------------------------------------------ | :--------- | :------------------------------------------------------ |
|  197 | [Rising Temperature](https://leetcode.com/problems/rising-temperature/)                                       | Easy       | [✅ Open](./06-date-time-logic/197-rising-temperature/) |
| 1141 | [User Activity for the Past 30 Days I](https://leetcode.com/problems/user-activity-for-the-past-30-days-i/)   | Easy       | ⬜ `1141-user-activity-for-the-past-30-days-i`          |
| 1193 | [Monthly Transactions I](https://leetcode.com/problems/monthly-transactions-i/)                               | Medium     | ⬜ `1193-monthly-transactions-i`                        |
| 1327 | [List the Products Ordered in a Period](https://leetcode.com/problems/list-the-products-ordered-in-a-period/) | Easy       | ⬜ `1327-list-the-products-ordered-in-a-period`         |
| 1890 | [The Latest Login in 2020](https://leetcode.com/problems/the-latest-login-in-2020/)                           | Easy       | ⬜ `1890-the-latest-login-in-2020`                      |

[⬆ Back to index](#problem-index)

### 07-strings-set-operations

|    # | Problem (LeetCode)                                                                                                         | Difficulty | Solution                                                                     |
| ---: | :------------------------------------------------------------------------------------------------------------------------- | :--------- | :--------------------------------------------------------------------------- |
|  602 | [Friend Requests II: Who Has the Most Friends](https://leetcode.com/problems/friend-requests-ii-who-has-the-most-friends/) | Medium     | ⬜ `0602-friend-requests-ii-who-has-the-most-friends`                        |
| 1484 | [Group Sold Products By The Date](https://leetcode.com/problems/group-sold-products-by-the-date/)                          | Easy       | [✅ Open](./07-strings-set-operations/1484-group-sold-products-by-the-date/) |
| 1517 | [Find Users With Valid E-Mails](https://leetcode.com/problems/find-users-with-valid-e-mails/)                              | Easy       | ⬜ `1517-find-users-with-valid-e-mails`                                      |
| 1527 | [Patients With a Condition](https://leetcode.com/problems/patients-with-a-condition/)                                      | Easy       | ⬜ `1527-patients-with-a-condition`                                          |
| 1667 | [Fix Names in a Table](https://leetcode.com/problems/fix-names-in-a-table/)                                                | Easy       | ⬜ `1667-fix-names-in-a-table`                                               |
| 1683 | [Invalid Tweets](https://leetcode.com/problems/invalid-tweets/)                                                            | Easy       | ⬜ `1683-invalid-tweets`                                                     |
| 1789 | [Primary Department for Each Employee](https://leetcode.com/problems/primary-department-for-each-employee/)                | Easy       | ⬜ `1789-primary-department-for-each-employee`                               |
| 1795 | [Rearrange Products Table](https://leetcode.com/problems/rearrange-products-table/)                                        | Easy       | ⬜ `1795-rearrange-products-table`                                           |
| 1907 | [Count Salary Categories](https://leetcode.com/problems/count-salary-categories/)                                          | Medium     | ⬜ `1907-count-salary-categories`                                            |
| 1965 | [Employees With Missing Information](https://leetcode.com/problems/employees-with-missing-information/)                    | Easy       | ⬜ `1965-employees-with-missing-information`                                 |

[⬆ Back to index](#problem-index)

### 08-dml-data-hygiene

|   # | Problem (LeetCode)                                                                | Difficulty | Solution                                                      |
| --: | :-------------------------------------------------------------------------------- | :--------- | :------------------------------------------------------------ |
| 196 | [Delete Duplicate Emails](https://leetcode.com/problems/delete-duplicate-emails/) | Easy       | [✅ Open](./08-dml-data-hygiene/196-delete-duplicate-emails/) |
| 627 | [Swap Sex of Employees](https://leetcode.com/problems/swap-sex-of-employees/)     | Easy       | [✅ Open](./08-dml-data-hygiene/627-swap-sex-of-employees/)   |

[⬆ Back to index](#problem-index)

### 09-advanced-multi-stage

|    # | Problem (LeetCode)                                                                  | Difficulty | Solution                           |
| ---: | :---------------------------------------------------------------------------------- | :--------- | :--------------------------------- |
|  262 | [Trips and Users](https://leetcode.com/problems/trips-and-users/)                   | Hard       | ⬜ `0262-trips-and-users`          |
|  550 | [Game Play Analysis IV](https://leetcode.com/problems/game-play-analysis-iv/)       | Medium     | ⬜ `0550-game-play-analysis-iv`    |
|  585 | [Investments in 2016](https://leetcode.com/problems/investments-in-2016/)           | Medium     | ⬜ `0585-investments-in-2016`      |
|  601 | [Human Traffic of Stadium](https://leetcode.com/problems/human-traffic-of-stadium/) | Hard       | ⬜ `0601-human-traffic-of-stadium` |
| 1341 | [Movie Rating](https://leetcode.com/problems/movie-rating/)                         | Medium     | ⬜ `1341-movie-rating`             |

[⬆ Back to index](#problem-index)
