-- ✅ Verify no duplicate emails
SELECT Email, COUNT(*) 
FROM Employee 
GROUP BY Email 
HAVING COUNT(*) > 1;

-- ✅ Check salary not less than minimum wage (e.g., 10000)
SELECT EmpName, Salary 
FROM Employee 
WHERE Salary < 10000;

-- ✅ Ensure every employee has a valid department
SELECT EmpName 
FROM Employee 
WHERE DeptID NOT IN (SELECT DeptID FROM Department);
