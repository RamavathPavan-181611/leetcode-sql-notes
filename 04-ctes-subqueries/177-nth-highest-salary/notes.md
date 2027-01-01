# 177. Nth Highest Salary

- **Pattern:** Sub-query (`SET`+`Distinct` + `Order by`, `limit`)
- **Why `SET + Distinct + Limit N, 1`:** repeated salary stored single time in result and limit N, 1 do offset of N rows then print a single row.set is used to update n to n -1 to match exact offset.
- **Why not `group by`:** solved but not useful campared to distinct.

- **Problem:** (https://leetcode.com/problems/nth-highest-salary/)
