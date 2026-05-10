package com.expenseapp.data.repository

import com.expenseapp.data.api.ExpenseApi
import com.expenseapp.data.api.ExpenseRequest
import com.expenseapp.data.api.RetrofitInstance
import com.expenseapp.model.Expense

class ExpenseRepository {
    private val api: ExpenseApi by lazy { RetrofitInstance.create<ExpenseApi>() }

    suspend fun getAllExpenses(): List<Expense> = api.getAllExpenses()

    suspend fun createExpense(request: ExpenseRequest): Expense = api.createExpense(request)

    suspend fun getExpenseById(id: Long): Expense = api.getExpenseById(id)

    suspend fun deleteExpense(id: Long) = api.deleteExpense(id)
}
