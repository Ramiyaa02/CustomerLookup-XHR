# Customer Lookup using JSP & XHR GET

A simple full-stack web application that fetches customer details from a MySQL database using **JSP backend** and **JavaScript XHR GET requests**. This project demonstrates how to perform asynchronous data retrieval without refreshing the page.

---

## 🔧 Technologies Used
- **Frontend:** HTML, CSS, JavaScript (XHR / AJAX)
- **Backend:** JSP (Java Server Pages)
- **Server:** Apache Tomcat (via XAMPP)
- **Database:** MySQL

---

## 🚀 Features
- Fetch customer details using AJAX (XHR GET)
- Display loading indicator while fetching
- Validate empty input
- Display “Customer Not Found” messages
- Clean separation of frontend (index.jsp) and backend (getcustomer.jsp)
- UTF-8 character support

---

## 📂 Project Structure

CustomerLookup-XHR/
│
├── index.jsp # Frontend UI + XHR GET code
├── getcustomer.jsp # Backend JSP + MySQL query
├── style.css # Basic styling
└── README.md # Project documentation


---

## 🗄 Database Setup

Create a database:



CREATE DATABASE labdb;


Table:



CREATE TABLE Customers (
CustomerId INT PRIMARY KEY,
Name VARCHAR(100),
Address VARCHAR(200),
City VARCHAR(100),
State VARCHAR(50),
Zip VARCHAR(20),
Phone VARCHAR(20),
Email VARCHAR(100)
);


Insert sample:



INSERT INTO Customers VALUES
(101,'Ravi Kumar','123 MG Road','Chennai','TN','600001','9876543210','ravi@example.com
');


---

## ▶️ How to Run
1. Place project files inside:
   `C:\xampp\tomcat\webapps\YourAppName`
2. Start **Apache** and **Tomcat** in XAMPP
3. Open browser:


http://localhost:8080/index.jsp

4. Enter Customer ID (e.g., **101**) and click *Get Customer Info*

---
## 🙌 Author
Ramiyaa Sundar

---

