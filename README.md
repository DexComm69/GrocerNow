# 🛒 GrocerNow

**An on-demand grocery delivery mobile app connecting users with fresh, locally sourced produce at affordable prices.**

> CSC264 Individual Project — Muhammad Iman Darwisy Bin Mohd Hafizuddin (2024439998) | Group A4CDCS1104B

---

## 📖 Table of Contents

- [Overview](#overview)
- [Problem Statement](#problem-statement)
- [Objectives](#objectives)
- [Features](#features)
- [App Design](#app-design)
- [Database Design](#database-design)
- [Project Scope](#project-scope)
- [Project Timeline](#project-timeline)
- [Comparison with Existing Apps](#comparison-with-existing-apps)

---

## Overview

GrocerNow is an on-demand grocery mobile app designed to simplify and modernize daily grocery shopping. It offers a clean, dedicated grocery-only experience — no ride-hailing, no food delivery clutter — just fresh produce from trusted local partner stores, delivered to your door.

The app targets everyday users who want a faster, more affordable, and more convenient alternative to physically visiting a grocery store.

---

## Problem Statement

The average household makes **1.6 grocery trips per week**, with each trip taking an average of **46 minutes** — before even accounting for travel time, traffic, and parking. Once inside the store, shoppers face limited produce availability and inconsistent freshness.

GrocerNow addresses these recurring pain points by bringing grocery shopping entirely to the user's phone.

---

## Objectives

- Provide a **user-friendly, on-demand grocery shopping experience** for everyday users
- Connect users with **quality produce from local partner stores** at the most affordable prices
- Measure success through:
  - User adoption rates
  - Partner store growth
  - Consistently competitive produce pricing month over month

---

## Features

| Feature | Description |
|---|---|
| 🚚 **On-demand Delivery** | Order groceries and have them delivered straight to your doorstep |
| 📦 **Real-time Produce Availability** | Live stock levels so users always know what's fresh and in stock |
| 🏪 **Store Partner Listings** | A curated directory of local, quality-focused partner stores |
| 📋 **Reusable Shopping List** | Save a grocery list and schedule it to be ordered automatically |

---

## App Design

### User Roles

The app supports four distinct actor types:

- **Customer** — browses produce, manages cart, places orders, tracks delivery, requests refunds
- **Store Partner** — manages inventory, prepares orders, views sales reports
- **Delivery Driver** — accepts/fulfills deliveries, updates delivery status, views earnings
- **Admin** — manages users and stores, generates platform-wide reports

### User Flow

1. Sign up / Log in
2. Browse produce from partner stores
3. Add items to cart, apply promo codes
4. Place order and make payment
5. Track delivery in real time
6. Receive order; request refund if needed

---

## Database Design

The database consists of the following core entities:

| Entity | Key Fields |
|---|---|
| `UserProfile` | user_id, user_name, user_email, user_role, driver_vehicle |
| `Store Partner` | store_id, owner_id, store_name, store_location, store_contact |
| `Product` | prod_id, store_id, prod_name, prod_category, prod_price, prod_qty |
| `Order` | order_id, cust_id, store_id, order_status, order_total, order_date |
| `Order_Item` | item_id, order_id, prod_id, item_quantity, item_unit_price |
| `Delivery` | delivery_id, driver_id, order_id, delivery_status, pickup_date, delivered_date |
| `Payment` | payment_id, order_id, payment_method, payment_amount, payment_status |

---

## Project Scope

- Developed for the latest **Android and iOS** devices
- Partners exclusively with **local, quality-driven stores**
- Focuses on securing the **lowest monthly produce prices** for budget-conscious users
- Provides partner stores a platform to grow their audience and revenue

---

## Project Timeline

| Activity | Month 1 | Month 2 | Month 3 | Month 4 |
|---|:---:|:---:|:---:|:---:|
| Specs | ✅ | | | |
| App UI/UX & Graphic Design | ✅ | | | |
| Backend Development | | ✅ | ✅ | |
| Frontend Development | | ✅ | ✅ | ✅ |
| QA | | | | ✅ |

---

## Comparison with Existing Apps

| | GrocerNow | GrabMart | RedMart |
|---|---|---|---|
| Grocery-only focus | ✅ | ❌ (multi-service) | ✅ |
| Local partner stores | ✅ | ⚠️ Mixed | ❌ |
| Affordability focus | ✅ | ⚠️ | ⚠️ |
| Real-time stock info | ✅ | ❌ | ❌ |
| Scheduled orders | ✅ | ❌ | ❌ |

GrocerNow differentiates itself from **GrabMart** by offering a dedicated, uncluttered grocery experience, and from **RedMart** by partnering with smaller local stores and prioritising fresh produce affordability.

---

*Universiti Teknologi MARA — Cawangan Perak, Kampus Tapah*
