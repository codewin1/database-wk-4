--Show the total payment amount for each payment date from payments table.
SELECT 
    paymentDate, 
    SUM(amount) AS total_amount
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;

--Find the average credit limit of each customer from customers table.

SELECT 
    customerName, 
    country, 
    AVG(creditLimit) AS avg_credit_limit
FROM customers
GROUP BY customerName, country;

--Find the total price of products ordered from orderdetails table.

SELECT 
    productCode, 
    SUM(quantityOrdered) AS total_quantity,
    SUM(quantityOrdered * priceEach) AS total_price
FROM orderdetails
GROUP BY productCode;


--Find the highest payment amount for each check number from payments table.

SELECT 
    checkNumber, 
    MAX(amount) AS highest_amount
FROM payments
GROUP BY checkNumber;