# 🧬 Esercitazione SQL – Visualizzare la Gerarchia dei Dipendenti (CTE Ricorsivo)

## 🧩 Descrizione

Questa esercitazione mostra come utilizzare un **CTE ricorsivo** per costruire e visualizzare la **gerarchia aziendale** dei dipendenti.  
L’obiettivo è assegnare a ciascun dipendente un **livello gerarchico** basato sulla catena di management (manager → subordinati).

---

## 🧱 Struttura della query

```sql
/*Show the employees hierarchy by displaying each employee's level within the organization*/

WITH RECURSIVE Hierarchy AS
(
    SELECT
        employeeid,
        firstname,
        managerid,
        1 AS Level
    FROM employees
    WHERE managerid IS NULL

    UNION ALL

    SELECT
        e.employeeid,
        e.firstname,
        e.managerid,
        Level + 1
    FROM employees AS e
    INNER JOIN Hierarchy AS ceh ON e.managerid = ceh.employeeid
)
SELECT *
FROM Hierarchy
ORDER BY employeeid;


🧠 Cosa fa la query
1️⃣ Individua i manager principali (root)
SELECT employeeid, firstname, managerid, 1 AS Level
FROM employees
WHERE managerid IS NULL


Questa parte trova i dipendenti che non hanno manager, ovvero il vertice della gerarchia.
Sono al Livello 1.

2️⃣ Costruisce ricorsivamente i livelli successivi
SELECT ...
FROM employees e
JOIN Hierarchy h ON e.managerid = h.employeeid


Per ogni dipendente la query:

trova il suo manager nella gerarchia

assegna il livello: Level + 1

continua finché tutta la catena non è esplorata

3️⃣ Output finale

Viene generata una tabella
```
