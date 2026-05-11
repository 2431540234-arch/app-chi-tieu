package com.example.myapplication;

public class ExpenseItem {
    private final String title;
    private final double amount;
    private final String category;
    private final String date;

    public ExpenseItem(String title, double amount, String category, String date) {
        this.title = title;
        this.amount = amount;
        this.category = category;
        this.date = date;
    }

    public String getTitle() {
        return title;
    }

    public double getAmount() {
        return amount;
    }

    public String getCategory() {
        return category;
    }

    public String getDate() {
        return date;
    }
}
