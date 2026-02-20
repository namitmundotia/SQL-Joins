 use company_db;
 
 Create table customer
(CustomerID int (10),
CustomerName varchar (30),
city varchar (30));

insert into customer
values
(1,'John Smith','New York'),
(2,'Mary Johnson','Chicago'),
(3,'Peter Adams','Los Angeles'),
(4,'Nancy Miller','Houston'),
(5,'Robert White','Miami');
select * from customer;

create table orders
(OrderID int (10),
CustomerID int (10),
OrderDate date,
Amount int (10));

insert into orders
values
(101,1,'2024-10-01',250),
(102,2,'2024-10-05',300),
(103,1,'2024-10-07',150),
(104,3,'2024-10-10',450),
(105,6,'2024-10-12',400);

select * from orders;

create table payments
(PaymentID varchar (10),
CustomerID int (20),
PaymentDate date,
Amount int (10));

insert into payments
values
('P001',1,'2024-10-02',250),
('P002',2,'2024-10-06',300),
('P003',3,'2024-10-11',450),
('P004',4,'2024-10-15',200);

select * from payments;

create table Employees3
(EmployeeID int (10),
EmployeeName varchar (20),
ManagerID int (10));

insert into Employees3
values
(1, 'Alex Green',null ),
(2,'Brian Lee',1),
(3,'Carol Ray',1),
(4,'David Kim',2),
(5,'Eva Smith',2);

select * from Employees3;

##Question 1. Retrieve all customers who have placed at least one order.

select distinct c.customerid, c.customername
from customer c
inner join orders o
on c.customerid=o.CustomerID;

##Question 2. Retrieve all customers and their orders, including customers who have not placed any orders.

select c.customerid, c.customername, o.OrderID,o.orderdate,o.Amount
from customer c
left join orders o
on c.customerid=o.CustomerID;

#Question 3. Retrieve all orders and their corresponding customers, including orders placed by unknown customers.

select o.CustomerID, o.OrderID, c.customername, o.orderdate,o.Amount
from orders o
left join customer c
on c.customerid=o.CustomerID;

#Question 4. Display all customers and orders, whether matched or not.

SELECT
    o.CustomerId,
     c.CustomerId,
    c.CustomerName,
    c.City,
    o.orderId,
    o.orderDate,
    o.Amount
from Customer c
left join Orders o
ON c.CustomerId = o.customerId;

##Question 5. Find customers who have not placed any orders.

use company_db;

select c.customerid,c.customername,p.paymentid
from  customer c 
left join payments p
on c.CustomerID=p.CustomerID
where p.PaymentID is null;

## Question 6. Retrieve customers who made payments but did not place any orders.

SELECT DISTINCT c.CustomerID, c.CustomerName, c.City
FROM Customer c
INNER JOIN Payments p 
    ON c.CustomerID = p.CustomerID
LEFT JOIN Orders o 
    ON c.CustomerID = o.CustomerID
WHERE o.CustomerID is NULL;

#Question 7. Generate a list of all possible combinations between Customers and Orders

select * from customer c
cross join orders o;

##Question 8. Show all customers along with order and payment amounts in one table.

select c.customerid, c.customername,o.orderid,p.amount 
from customer c
left join orders o
on c.customerid=o.CustomerID
left join payments p
on c.customerid=p.CustomerID;


##Question 9. Retrieve all customers who have both placed orders and made payments

select distinct
o.OrderID,o.customerid,o.amount
 from orders o
inner join payments p
on o.CustomerID = p.CustomerID;




