/*Show the employees hierarchy by displaying each employee's level within the organization*/
with RECURSIVE Hierarchy as
( SELECT 
    employeeid, firstname, managerid, 1 AS Level
FROM
   employees
WHERE
    managerid IS NULL
    
    union all

SELECT 
    e.employeeid, e.firstname, e.managerid, Level + 1
FROM
    employees AS e
        INNER JOIN
    Hierarchy AS ceh ON e.managerid = ceh.employeeid
)
SELECT 
    *
FROM
    Hierarchy
ORDER BY employeeid;