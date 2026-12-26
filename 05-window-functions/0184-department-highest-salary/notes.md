# 184. Department Highest Salary

- **Pattern:** Window Function (`DENSE_RANK()` + `PARTITION BY`)
- **Why `DENSE_RANK()`:** Keeps ties at rank `1` (if two employees tie for highest salary in IT, both are returned).
- **Why not `ROW_NUMBER()`:** Would arbitrarily drop tied top earners.
- **Gotcha:** `GROUP BY` alone can't easily return the employee's `name` alongside the max salary without a join/subquery or window function.
- **Follow-up to test locally:** Empty department, ties at `#1`, and `NULL`s in `salary`.
- # 184. Department Highest Salary

- **Problem:** [LeetCode 184 — Department Highest Salary](https://leetcode.com/problems/department-highest-salary/)
- **Pattern:** Window Function (`DENSE_RANK()` + `PARTITION BY`)

