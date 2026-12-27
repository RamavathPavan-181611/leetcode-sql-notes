# 176. Second Highest Salary

- **Pattern:** Subquery (`max()` )
- **Why `Subquery`:** subquery with two max functions, one returns first max and other returns second max avoids duplicate problem and no need to do order by.
- **Why not `single max()` :** may return the first max but to get single value of second max need of using two max() function.

- **Gotcha:** `DENSE_RANK() + PARTITION BY` can be used for solving this problem

- **Problem:** [LeetCode 176 — Second Highest Salary](https://leetcode.com/problems/second-highest-salary/)
