# 🚀 GrocerNow - On-Demand Grocery Delivery Ecosystem

A robust, multi-tenant full-stack application connecting Customers, Merchants, and Drivers in real-time. Built using FlutterFlow for cross-platform client delivery and Supabase/PostgreSQL for backend transactions.

## 📌 Core Features

Role-Based Architecture: Automated onboarding routing that isolates distinct interfaces for Customers, Independent Merchants, and Dispatch Drivers.

Transactional Checkout Pipeline: Utilizes atomic multi-table processing to safely instantiate consumer order documents alongside dynamic item children.

Real-Time Job Board: Exploits PostgreSQL data isolation to broadcast unassigned delivery tickets to regional drivers instantly upon checkout.
