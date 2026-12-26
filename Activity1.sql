CREATE TABLE IF NOT EXISTS Salesman(
Salesman_id TEXT PRIMARY KEY,
name TEXT,
city TEXT,
Comission TEXT
);

INSERT INTO Salesman(Salesman_id,name,city,Comission) VALUES
('5001','James Hoog','New York','0.15'),
('5002','Nail Knite','Paris','0.13'),
('5005','Pit Alex','London','0.11'),
('5006','Mc Lyon','Paris','0.14'),
('5007','Paul Adam','Rome','0.13'),
('5003','Lausen Hen','San Jose','0.12');


CREATE TABLE IF NOT EXISTS Customer(
Customer_id TEXT,
cust_name TEXT PRIMARY KEY,
city  TEXT,
grade TEXT,
Salesman_id TEXT
);

INSERT INTO Customer(customer_id,cust_name,city,grade,Salesman_id)
VALUES
("3002","nick rimando","new york","100","5001"),
("3007","brad davis","new york","200","5001"),
("3005","graham zusi","california","200","5002"),
("3008","julian green","london","300","5002"),
("3004","fabian johnson","paris","300","5006"),
("3009","geoff cameron","berlin","100","5003"),
("3003","jozy altidor","moscow","200","5007"),
("3001","brad guzan","london","","5005");

CREATE TABLE IF NOT EXISTS Orders(
Ord_no TEXT PRIMARY KEY,
purch_amt TEXT,
Ord_date TEXT,
Customer_id TEXT,
Salesman_id TEXT
);
INSERT INTO Orders(Ord_no,purch_amt,Ord_date,Customer_id,Salesman_id)
VALUES
("70001","150.5","2012-10-05","3005","5002"),
("70009","270.65","2012-09-10","3001","5001"),
("70002","65.26","2012-10-05","3002","5003"),
("70004","110.5","2012-08-17","3009","5007"),
("70007","948.5","2012-09-10","3005","5005"),
("70005","2400.6","2012-07-27","3007","5006");

SELECT * FROM Salesman;
SELECT * FROM Customer;
SELECT * FROM Orders;

SELECT Customer.cust_name,Salesman.name FROM Customer JOIN Salesman ON Customer.Salesman_id = Salesman.Salesman_id;
SELECT Customer.cust_name,Salesman.name,Salesman.city FROM Customer JOIN Salesman ON Customer.city = Salesman.city;
SELECT Orders.Ord_no,Customer.cust_name,Orders.Customer_id,Orders.Salesman_id FROM Orders JOIN Customer ON Orders.Customer_id=Customer.Customer_id JOIN Salesman ON Orders.Salesman_id = Salesman.Salesman_id WHERE LOWER (Customer.city)<> LOWER (Salesman.city)
SELECT Orders.Ord_no, Customer.cust_name FROM Customer JOIN Orders ON Orders.Customer_id = Customer.Customer_id
SELECT Customer.cust_name, Customer.grade FROM Customer JOIN Salesman ON Customer.Salesman_id = Salesman.Salesman_id WHERE Customer.grade IS NOT NULL
SELECT Orders.Ord_no,Customer.cust_name,Customer.grade,
Salesman.Comission AS "Comission %",
Orders.purch_amt*Salesman.Comission AS
"Comission" FROM Customer JOIN Salesman ON 
Customer.Salesman_id=Salesman.Salesman_id JOIN Orders ON
Orders.Customer_id=Customer.Customer_id WHERE Customer.grade>=200;

SELECT Orders.*,Customer.* FROM Customer JOIN Orders ON Orders.Customer_id=Customer.Store_customer_id WHERE Orders.Date="2012-10-05";

SELECT Customer.cust_name,Salesman.name,Salesman.Comission FROM
Salesman JOIN Customer ON 
Customer.Salesman_id=Salesman.Salesman_id WHERE 
Salesman.Comission BETWEEN 0.12 AND 0.14;