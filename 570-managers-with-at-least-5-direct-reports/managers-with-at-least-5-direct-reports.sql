# Write your MySQL query statement below
SELECT e.name FROM Employee e
WHERE id IN(
    SELECT managerID
    FROM Employee
    GROUP BY managerID
    HAVING COUNT(*) >=5
);
