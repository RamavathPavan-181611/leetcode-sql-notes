# 570. Managers with at Least 5 Direct Reports

- **Pattern:** Grouping and Aggregation(`Group by` + `Having` + `sub-query`)
- **Why `sub-query with group by`:** group the managerId with atleast 5 occurances then this id are used for mapping with employee id.
- **Why not `where`:** alone can't solve the problem but using it as an add-on to check that managerId is not null while grouping is helpful.

- **Problem:** (https://leetcode.com/problems/managers-with-at-least-5-direct-reports/)
