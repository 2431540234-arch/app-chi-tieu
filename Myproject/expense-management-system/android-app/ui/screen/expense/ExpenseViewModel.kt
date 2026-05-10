package com.expenseapp.ui.screen.expense

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.expenseapp.data.api.ExpenseRequest
import com.expenseapp.data.repository.ExpenseRepository
import com.expenseapp.model.Expense
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.launch

sealed class ExpenseUiState {
    object Loading : ExpenseUiState()
    data class Success(val items: List<Expense>) : ExpenseUiState()
    data class Error(val message: String) : ExpenseUiState()
}

class ExpenseViewModel(
    private val repo: ExpenseRepository = ExpenseRepository()
) : ViewModel() {
    private val _state = MutableStateFlow<ExpenseUiState>(ExpenseUiState.Loading)
    val state: StateFlow<ExpenseUiState> = _state

    init {
        loadExpenses()
    }

    fun loadExpenses() {
        viewModelScope.launch {
            _state.value = ExpenseUiState.Loading
            try {
                val list = repo.getAllExpenses()
                _state.value = ExpenseUiState.Success(list)
            } catch (e: Exception) {
                _state.value = ExpenseUiState.Error(e.message ?: "Failed to load")
            }
        }
    }

    fun addExpense(title: String, amount: Double, category: String, date: String) {
        viewModelScope.launch {
            try {
                val req = ExpenseRequest(title, amount, category, date)
                repo.createExpense(req)
                loadExpenses()
            } catch (_: Exception) {
                // ignore for now
            }
        }
    }

    fun deleteExpense(id: Long) {
        viewModelScope.launch {
            try {
                repo.deleteExpense(id)
                loadExpenses()
            } catch (_: Exception) {
                // ignore
            }
        }
    }
}
