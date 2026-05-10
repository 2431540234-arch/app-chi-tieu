package com.expenseapp.model

data class User(
    val id: Long,
    val username: String,
    val email: String,
    val token: String? = null // Dùng cho AuthResponse
)