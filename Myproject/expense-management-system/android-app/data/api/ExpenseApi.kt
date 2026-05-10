package com.expenseapp.data.api

import com.expenseapp.model.Expense
import retrofit2.http.*

interface ExpenseApi {
    @GET("api/expenses")
    suspend fun getAllExpenses(): List<Expense>

    @POST("api/expenses")
    suspend fun createExpense(@Body request: ExpenseRequest): Expense

    @GET("api/expenses/{id}")
    suspend fun getExpenseById(@Path("id") id: Long): Expense

    @DELETE("api/expenses/{id}")
    suspend fun deleteExpense(@Path("id") id: Long): Unit
}

// DTO cho Request
data class ExpenseRequest(
    val title: String,
    val amount: Double,
    val category: String,
    val date: String,
    val description: String? = null
)