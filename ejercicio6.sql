3-
SELECT c.id_cuenta, c.saldo
FROM Cuentas c
INNER JOIN Clientes cl
    ON c.id_cliente = cl.id_cliente
WHERE cl.edad = (
    SELECT MAX(edad)
    FROM Clientes
);

4-
SELECT AVG(DISTINCT cl.edad) AS promedio_edad
FROM Clientes cl
INNER JOIN Cuentas c
    ON cl.id_cliente = c.id_cliente
WHERE c.saldo < 0;

5-
SELECT cl.nombre, COUNT(c.id_cuenta) AS cantidad_cuentas
FROM Clientes cl
INNER JOIN Cuentas c
    ON cl.id_cliente = c.id_cliente
GROUP BY cl.nombre
HAVING COUNT(c.id_cuenta) > 1;

6-
SELECT cl.nombre, SUM(c.saldo) AS saldo_total
FROM Clientes cl
INNER JOIN Cuentas c
    ON cl.id_cliente = c.id_cliente
GROUP BY cl.nombre
HAVING COUNT(c.id_cuenta) > 1;

7-
SELECT cl.nombre, SUM(c.saldo) AS saldo_total
FROM Clientes cl
INNER JOIN Cuentas c
    ON cl.id_cliente = c.id_cliente
WHERE cl.id_cliente IN (
    SELECT id_cliente
    FROM Cuentas
    WHERE saldo < 0
)
GROUP BY cl.nombre;
