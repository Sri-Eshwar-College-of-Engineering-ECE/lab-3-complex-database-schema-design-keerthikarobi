# E-Commerce Database Schema (PostgreSQL)

## 📌 Description
This project implements a PostgreSQL database schema for an e-commerce system.

## 🧱 Tables
- Users
- Products (with JSONB attributes)
- Inventory
- Orders
- Order Items
- Payments

## 🔥 Key Feature
JSONB is used to store dynamic product attributes such as RAM, brand, size, etc.

## 🔗 Relationships
- Users → Orders
- Orders → Order Items
- Products → Order Items
- Orders → Payments
- Products → Inventory

## 🛠️ Technologies
- PostgreSQL
- SQL

## 🚀 How to Run
1. Create database
2. Run schema.sql
3. Run insert_data.sql
4. Run queries.sql
