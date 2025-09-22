# 📦 Jinbo E-Commerce Database  

This project contains the SQL schema and sample data for an **E-commerce Management System** named **Jinbo**.  
It is designed to manage **customers, products, categories, orders, order items, and payments**.  

---

## 📌 Features  

- **Customers Table** → Stores customer information (name, email, phone, address).  
- **Categories Table** → Groups products into categories (e.g., Electronics, Clothing, Books).  
- **Products Table** → Contains all products, descriptions, prices, stock levels, and linked categories.  
- **Orders Table** → Tracks customer orders, their status (Pending, Shipped, Completed, Cancelled), and date.  
- **Orders_item Table** → Holds details of products in each order (quantity, price, amount).  
- **Payments Table** → Records payments made for ordered items.  

---

## 🗂 Database Schema  

The database has **6 tables**:  

1. **Customers**  
   - Stores customer personal details.  
   - `User_id` is the primary key.  

2. **Categories**  
   - Groups products into categories.  
   - `Categories_id` is the primary key.  

3. **Products**  
   - Stores product details (name, description, price, stock).  
   - Linked to `Categories` via foreign key.  

4. **Orders**  
   - Represents customer orders.  
   - Linked to `Customers` via `User_id`.  

5. **Orders_item**  
   - Stores product details inside each order.  
   - Linked to `Products` and `Customers`.  

6. **Payments**  
   - Stores payment records for items.  
   - Linked to `Orders_item`.  

---

## 🛠 SQL Setup  

1. **Create Database**  

```sql
CREATE DATABASE IF NOT EXISTS Jinbo;
USE Jinbo;
