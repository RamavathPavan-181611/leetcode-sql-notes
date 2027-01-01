# 586. Customer Placing the Largest Number of Orders

- **Pattern:** grouping and aggregation (`group by` + `order by` + `limit`)
- **Why `order by + limit`:** order the count in descending order and limit only first record.
- **Why not `having`:** works for column that selected.
- **alternative** can be solved using window function.

- **Problem:** (https://leetcode.com/problems/customer-placing-the-largest-number-of-orders/)
