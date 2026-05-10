package com.example.myapplication;

import android.content.Intent;
import android.os.Bundle;
import android.widget.ImageButton;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;
import androidx.lifecycle.lifecycleScope;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

import com.expenseapp.data.repository.ExpenseRepository;
import com.expenseapp.model.Expense;
import com.google.android.material.button.MaterialButton;
import com.google.android.material.floatingactionbutton.FloatingActionButton;

import java.util.ArrayList;
import java.util.List;

import kotlinx.coroutines.launch;

public class ExpenseActivity extends AppCompatActivity {
    private ExpenseRepository expenseRepository;
    private RecyclerView expenseRecyclerView;
    private ExpenseAdapter expenseAdapter;
    private ProgressBar progressBar;
    private TextView emptyState;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_expenses);

        expenseRepository = new ExpenseRepository();

        ImageButton backButton = findViewById(R.id.btnBack);
        expenseRecyclerView = findViewById(R.id.rvExpenses);
        progressBar = findViewById(R.id.progressBar);
        emptyState = findViewById(R.id.tvEmptyState);
        FloatingActionButton fabAdd = findViewById(R.id.fabAddExpense);

        expenseRecyclerView.setLayoutManager(new LinearLayoutManager(this));
        expenseAdapter = new ExpenseAdapter(new ArrayList<>());
        expenseRecyclerView.setAdapter(expenseAdapter);

        backButton.setOnClickListener(v -> finish());
        fabAdd.setOnClickListener(v -> Toast.makeText(this, "Add expense feature coming soon", Toast.LENGTH_SHORT).show());

        loadExpenses();
    }

    private void loadExpenses() {
        progressBar.setVisibility(android.view.View.VISIBLE);
        emptyState.setVisibility(android.view.View.GONE);

        lifecycleScope.launch(() -> {
            try {
                List<Expense> expenses = expenseRepository.getAllExpenses();
                
                if (expenses == null || expenses.isEmpty()) {
                    emptyState.setVisibility(android.view.View.VISIBLE);
                    expenseRecyclerView.setVisibility(android.view.View.GONE);
                } else {
                    expenseRecyclerView.setVisibility(android.view.View.VISIBLE);
                    emptyState.setVisibility(android.view.View.GONE);
                    expenseAdapter.updateData(expenses);
                }
            } catch (Exception e) {
                Toast.makeText(ExpenseActivity.this, "Failed to load expenses: " + e.getMessage(), Toast.LENGTH_LONG).show();
                emptyState.setText("Error loading expenses");
                emptyState.setVisibility(android.view.View.VISIBLE);
            } finally {
                progressBar.setVisibility(android.view.View.GONE);
            }
            return null;
        });
    }
}
