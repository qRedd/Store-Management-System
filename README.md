# Store Management System (Dual-Stack Architecture)

![Java](https://img.shields.io/badge/Java-JSP%2FJDBC-orange?style=for-the-badge&logo=java)
![Python](https://img.shields.io/badge/Python-Flask%2FSQLAlchemy-blue?style=for-the-badge&logo=python)
![MySQL](https://img.shields.io/badge/MySQL-Database-blue?style=for-the-badge&logo=mysql)
![Architecture](https://img.shields.io/badge/Architecture-Dual--Stack-success?style=for-the-badge)

A robust e-commerce management solution featuring a **shared MySQL backend** accessed through two distinct web interfaces. This project demonstrates advanced software engineering principles, including ACID transactions, referential integrity, and cross-platform data management.

---

## 🏗️ Core Architecture

The system revolves around a centralized relational database that maintains consistency across different administrative environments.

### 🗄️ Database Schema
Composed of three primary entities with strict referential integrity:
* **Clients:** Manages identity and contact details (Name, Email, Phone, Address).
* **Products:** Controls inventory with real-time stock tracking (Name, Price, Category, Stock).
* **Orders:** An [M:N] relationship table linking clients and products, featuring complex status transitions and payment metadata.

---

## ☕ Java Interface (JSP & JDBC)
Developed using a classic enterprise approach, focusing on low-level database control and server-side rendering.

![Java Dashboard](screenshots/java_dashboard.png)

![Orders Page](screenshots/orders_python.png)

* **Technology Stack:** JSP, JDBC, Apache Tomcat v11, Bootstrap 5, Vanilla JS.
* **Key Logic:**
    * **Centralized Connection:** Managed via a dedicated `db.jsp` module to eliminate code redundancy.
    * **Manual Transaction Management:** Implements `setAutoCommit(false)` and `rollback()` for critical stock operations, ensuring "All or Nothing" atomicity.
    * **Performance:** Uses **Batch Processing** (`addBatch`, `executeBatch`) for efficient multiple-record deletion.
    * **UI/UX:** Native **Dark Mode** with persistent `localStorage` and dynamic CSS animations (Soft Entry/Pulse).

---

## 🐍 Python Interface (Flask & SQLAlchemy)
A modern implementation focused on modularity and high-level abstraction through an ORM.

![Python Dashboard](screenshots/python_dashboard.png)

![Orders Page](screenshots/orders_java.png)

* **Technology Stack:** Flask, SQLAlchemy (ORM), Jinja2, Glassmorphism CSS.
* **Key Logic:**
    * **Transactional Helper:** A custom `executa_actiune_bd` wrapper manages the session lifecycle, guaranteeing data integrity through centralized commit/rollback logic.
    * **Smart Inventory Guard:** Advanced logic for order modifications—automatically restoring stock for canceled orders and verifying availability for reactivated ones.
    * **Security:** Built-in protection against SQL Injection via parameterized SQLAlchemy queries.
    * **UI/UX:** **Glassmorphism** design language with predictive search (autocomplete) and a floating action bar for batch operations.

---

## 🛡️ Business Rules & Integrity
Both interfaces implement a unified set of logic constraints to prevent data corruption:
* **Atomic Transactions:** Stock is only decremented if the order is successfully saved.
* **Referential Integrity Checks:** Prevents deletion of clients or products that are associated with active orders to maintain historical consistency.
* **Duplicate Prevention:** Unique constraints on email addresses handled via backend exception catching.

---


## 🚀 Setup & Installation

### 1. Database Configuration
1. Import the SQL schema located in the `/Database` folder into your MySQL server.
2. Update connection strings in `db.jsp` (Java) and `app.py` (Python).

### 2. Java Application
1. Open the project in **Eclipse IDE**.
2. Deploy to an **Apache Tomcat** server.
3. Access the interface at the assigned localhost port.

### 3. Python Application
1. Navigate to the `/Python_App` folder.
2. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

3.  Run the application:
	```bash
	python app.py
	```
	
	