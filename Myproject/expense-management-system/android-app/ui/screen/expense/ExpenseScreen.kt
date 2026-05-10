package com.expenseapp.ui.screen.expense

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

@Composable
fun ExpenseScreen(viewModel: ExpenseViewModel = androidx.lifecycle.viewmodel.compose.viewModel()) {
    val state by viewModel.state.collectAsState()

    Column(modifier = Modifier.padding(16.dp)) {
        when (state) {
            is ExpenseUiState.Loading -> Text("Loading expenses...")
            is ExpenseUiState.Error -> Text((state as ExpenseUiState.Error).message)
            is ExpenseUiState.Success -> {
                val items = (state as ExpenseUiState.Success).items
                items.forEach { e ->
                    Card(modifier = Modifier
                        .fillMaxWidth()
                        .padding(vertical = 6.dp)
                        .clickable { /* show details */ }) {
                        Text(text = "${e.title} — ${e.amount}", modifier = Modifier.padding(12.dp))
                    }
                }
                Button(onClick = { viewModel.loadExpenses() }, modifier = Modifier.padding(top = 8.dp)) {
                    Text("Refresh")
                }
            }
        }
    }
}
