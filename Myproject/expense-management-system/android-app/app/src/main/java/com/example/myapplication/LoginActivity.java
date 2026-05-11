package com.example.myapplication;

import android.content.Intent;
import android.os.Bundle;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;

import com.google.android.material.button.MaterialButton;

public class LoginActivity extends AppCompatActivity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_login);

        ImageView backButton = findViewById(R.id.btnBack);
        MaterialButton loginButton = findViewById(R.id.btnLoginSubmit);
        EditText emailInput = findViewById(R.id.etEmail);
        EditText passwordInput = findViewById(R.id.etPassword);
        TextView registerLink = findViewById(R.id.tvGoToRegister);

        backButton.setOnClickListener(v -> finish());

        registerLink.setOnClickListener(v -> startActivity(new Intent(this, RegisterActivity.class)));

        loginButton.setOnClickListener(v -> {
            String email = emailInput.getText().toString().trim();
            String password = passwordInput.getText().toString().trim();

            if (email.isEmpty() || password.isEmpty()) {
                Toast.makeText(this, "Please fill in all fields", Toast.LENGTH_SHORT).show();
                return;
            }

            performLogin(email, password, loginButton);
        });
    }

    private void performLogin(String email, String password, MaterialButton loginButton) {
        loginButton.setEnabled(false);

        // Temporary offline flow: allow navigation without backend login.
        loginButton.postDelayed(() -> {
            loginButton.setEnabled(true);
            Toast.makeText(LoginActivity.this, "Login successful", Toast.LENGTH_SHORT).show();

            Intent intent = new Intent(LoginActivity.this, ExpenseActivity.class);
            startActivity(intent);
            finish();
        }, 600);
    }
}
