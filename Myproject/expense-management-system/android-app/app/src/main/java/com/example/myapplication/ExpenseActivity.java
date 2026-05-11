package com.example.myapplication;

import android.content.Intent;
import android.os.Bundle;
import android.widget.ImageButton;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

import com.google.android.material.floatingactionbutton.FloatingActionButton;

import java.util.ArrayList;
import java.util.List;

public class ExpenseActivity extends AppCompatActivity {
    private RecyclerView expenseRecyclerView;
    private ExpenseAdapter expenseAdapter;
    private ProgressBar progressBar;
    private TextView emptyState;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_expenses);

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

        // Temporary offline list to keep app usable before backend integration.
        expenseRecyclerView.postDelayed(() -> {
            List<ExpenseItem> expenses = new ArrayList<>();
            expenses.add(new ExpenseItem("Coffee", 2.5, "Food", "2026-05-10"));
            expenses.add(new ExpenseItem("Bus ticket", 1.2, "Transport", "2026-05-10"));

            if (expenses.isEmpty()) {
                emptyState.setVisibility(android.view.View.VISIBLE);
                expenseRecyclerView.setVisibility(android.view.View.GONE);
            } else {
                expenseRecyclerView.setVisibility(android.view.View.VISIBLE);
                emptyState.setVisibility(android.view.View.GONE);
                expenseAdapter.updateData(expenses);
            }
            progressBar.setVisibility(android.view.View.GONE);
        }, 500);
    }
}
