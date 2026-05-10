package com.example.myapplication;

import android.content.Intent;
import android.os.Bundle;
import android.widget.ImageButton;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;
import androidx.lifecycle.lifecycleScope;

import com.expenseapp.data.api.LoginRequest;
import com.expenseapp.data.api.TokenHolder;
import com.expenseapp.data.repository.AuthRepository;
import com.expenseapp.data.storage.SecureStorage;
import com.google.android.material.button.MaterialButton;
import com.google.android.material.textfield.TextInputEditText;

import kotlinx.coroutines.launch;

public class LoginActivity extends AppCompatActivity {
    private AuthRepository authRepository;
    private SecureStorage secureStorage;
    private ProgressBar progressBar;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_login);

        authRepository = new AuthRepository();
        secureStorage = new SecureStorage(this);

        ImageButton backButton = findViewById(R.id.btnBack);
        MaterialButton loginButton = findViewById(R.id.btnLogin);
        TextInputEditText emailInput = findViewById(R.id.inputEmail);
        TextInputEditText passwordInput = findViewById(R.id.inputPassword);
        TextView registerLink = findViewById(R.id.txtRegisterLink);
        progressBar = findViewById(R.id.progressBar);

        backButton.setOnClickListener(v -> finish());

        registerLink.setOnClickListener(v -> startActivity(new Intent(this, RegisterActivity.class)));

        loginButton.setOnClickListener(v -> {
            String email = emailInput.getText().toString().trim();
            String password = passwordInput.getText().toString().trim();

            if (email.isEmpty() || password.isEmpty()) {
                Toast.makeText(this, "Please fill in all fields", Toast.LENGTH_SHORT).show();
                return;
            }

            performLogin(email, password, loginButton, progressBar);
        });
    }

    private void performLogin(String email, String password, MaterialButton loginButton, ProgressBar progressBar) {
        loginButton.setEnabled(false);
        progressBar.setVisibility(android.view.View.VISIBLE);

        lifecycleScope.launch(() -> {
            try {
                LoginRequest request = new LoginRequest(email, password);
                var response = authRepository.login(request);
                
                TokenHolder.INSTANCE.setToken(response.getToken());
                secureStorage.saveToken(response.getToken());
                
                Toast.makeText(LoginActivity.this, "Login successful", Toast.LENGTH_SHORT).show();
                
                Intent intent = new Intent(LoginActivity.this, ExpenseActivity.class);
                startActivity(intent);
                finish();
            } catch (Exception e) {
                Toast.makeText(LoginActivity.this, "Login failed: " + e.getMessage(), Toast.LENGTH_LONG).show();
            } finally {
                loginButton.setEnabled(true);
                progressBar.setVisibility(android.view.View.GONE);
            }
            return null;
        });
    }
}
