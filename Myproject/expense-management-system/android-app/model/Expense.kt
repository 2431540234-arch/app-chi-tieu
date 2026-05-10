package com.expenseapp.model

data class Expense(
    val id: Long,
    val title: String,
    val amount: Double,
    val category: String,
    val date: String, // ISO 8601 format
    val description: String? = null
)