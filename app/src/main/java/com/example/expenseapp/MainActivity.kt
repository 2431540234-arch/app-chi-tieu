package com.example.expenseapp

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import com.example.expenseapp.ui.screen.auth.LoginScreen // Nhớ import đường dẫn này

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            // Thay thế Text bằng giao diện Login
            LoginScreen()
        }
    }
}