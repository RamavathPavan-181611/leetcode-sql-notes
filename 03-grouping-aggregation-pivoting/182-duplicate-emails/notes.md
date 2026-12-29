# 182. Duplicate Emails

- **Pattern:** Grouping + Aggregation (`Group by` + `Having` + `Count`)
- **Why `Group by`:** group emails then find count of same emails.
- **Why not `where`:** with where not able to find count because it applied before grouping.
- **Gotcha:** `Group by` alone can't solve no need check count repeated emails with having and count function.
- **alternative** try to find the alternative solution which it optimal to this.

- **Problem:** (https://leetcode.com/problems/duplicate-emails/)
