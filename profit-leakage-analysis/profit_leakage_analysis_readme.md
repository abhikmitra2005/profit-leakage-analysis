# Profit Leakage Analysis in E-commerce Business

## What this project is about

In this project, I tried to understand a simple but important problem:

Why is the business making sales but still not making enough profit?

Instead of just building charts, I focused on digging into the data and finding the real reason behind profit issues.

---

## Problem I explored

The dataset shows good sales numbers, but profit is not consistent.  

So I wanted to figure out:
- Is discount causing the problem?
- Are some products or categories underperforming?
- Is it a pricing issue or a demand issue?

---

## About the dataset

- Around 15,000 rows of data  
- Includes:
  - Orders and customers  
  - Product categories & sub-categories  
  - Sales, discount, quantity, and profit  

---

## What I did step-by-step

### 1. Data checking (before analysis)

Before jumping into analysis, I made sure the data is reliable:

- Checked for missing values  
- Checked duplicate orders  
- Verified ranges like:
  - Discount (should be between 0–0.5)
  - Quantity (should not be negative)

---

### 2. Understanding discount impact

I wanted to see how discount affects both sales and profit.

What I found:
- Higher discount leads to lower profit (expected)
- But also, higher discount leads to lower sales

This was surprising.

Insight:
Discount is not helping sales and is reducing profit.

---

### 3. Category-level analysis

Then I checked how different categories behave.

What I found:
- Furniture starts making losses when discounts are high  
- Technology still stays profitable even with discounts  

Insight:
Not all categories react the same way to discounts

