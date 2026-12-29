# 608. Tree Node

- **Pattern:** Filtering Nulls and conditional using (`CTE` + `UNION`)
- **Why `CTE`:** it can be solved without using cte(common table expression) just by replacing `select id from showNode ` to `select distinct p_id from Tree where p_id is not NULL` , just used cte to look user friendly.
- **Why not `UNION ALL`:** to avoid the duplicate records
- **Gotcha:** `single select statement` cannot solve this to checkup three happening differently.
- **alternative** try to find the alternative solution which it optimal to this.

- **Problem:** (https://leetcode.com/problems/tree-node/)
