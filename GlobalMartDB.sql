use Globalmart;
create table suppliers(
SupplierID int primary key,
SupllierName VARCHAR(100),
ContactName VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(20),
Address varchar(255),
Country varchar(100)
);
create table warehouses(
WarehouseID Int primary key,
WarehouseName varchar(100),
Location varchar(255),
capacity int,
ManagerName varchar(100)
);
create table categories(
CatergoryID INT primary key,
CategoryName varchar(50),
Description text
);
create table customers(
CustomerID int primary key,
FirstName VARCHAR(50),
LastName varchar(50),
Email varchar(100),
Phone varchar(20),
Address varchar(25),
City varchar(100),
Country varchar(100),
PostalCode varchar(20),
RegistrationDate date
);
create table products(
ProductID int primary key,
productName varchar(100),
CatergoryID INT,
foreign key (CatergoryID) references categories(CatergoryID),
SupplierID int,
foreign key (SupplierID) references suppliers(SupplierID),
UnitPrice decimal(10,2),
UnitsInStock int,
ReOrderLevel int,
Discontinued tinyint(1)
);
create table employees(
EmployeeID int primary key,
FirstName varchar(50),
LastName varchar(50),
Email varchar(100),
HireDate DATE,
Role VARCHAR(50),
WarehouseID int,
foreign key(WarehouseID) references warehouses(WarehouseID) 
);
create table orders(
OrderID int primary key,
CustomerID int,
foreign key(CustomerID) references customers(CustomerID),
EmployeeID int,
foreign key(EmployeeID) references employees(EmployeeID),
OrderDate datetime,
ShippingAddress varchar(255),
City varchar(100),
Country varchar(100),
PostalCode varchar(20),
ShippingCost decimal(10,2), 
Status Enum('Pending','Shipped','delivered','Cancelled')
);
create table orderdetails(
OrderDetailID int primary key,
OrderID int,
foreign key(OrderID) references orders(OrderID),
ProductID int,
Foreign key(ProductID) references products(ProductID),
Quantity int,
UnitPrice decimal(10,2),
Discount decimal(5,2)
);
create table inventory(
InventoryID int primary key,
ProductID int,
Foreign key(ProductID) references products(ProductID),
WarehouseID int,
foreign key(WarehouseID) references warehouses(WarehouseID),
Quantity int,
LastUpdated datetime 
);