package com.example.myapplication;

import android.os.Bundle;
import android.content.Intent;
import android.widget.ImageButton;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;

import com.google.android.material.button.MaterialButton;

public class RegisterActivity extends AppCompatActivity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_register);

        ImageButton backButton = findViewById(R.id.btnBack);
        MaterialButton registerButton = findViewById(R.id.btnRegister);
        TextView signInLink = findViewById(R.id.txtSignInLink);

        backButton.setOnClickListener(v -> finish());
        signInLink.setOnClickListener(v -> startActivity(new Intent(this, LoginActivity.class)));
        registerButton.setOnClickListener(v -> Toast.makeText(this, "Register UI ready", Toast.LENGTH_SHORT).show());
    }
}
