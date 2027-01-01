# 183. Customers Who Never Order

- **Pattern:** Join (`left-join` + `where`)
- **Why `left-join`:** gives results containing all records of left table with matching value from right table and unmatched becomes null.
- **Why not `right-join`:** right table only have orders details not all customer details.
- **Gotcha:** `where` can be applied to check the condition after apply join.

- **Problem:** (https://leetcode.com/problems/customers-who-never-order/)
