package com.expenseapp.data.repository

import com.expenseapp.data.api.AuthApi
import com.expenseapp.data.api.LoginRequest
import com.expenseapp.data.api.RegisterRequest
import com.expenseapp.data.api.RetrofitInstance
import com.expenseapp.model.User

class AuthRepository {
    private val api: AuthApi by lazy { RetrofitInstance.create<AuthApi>() }

    suspend fun login(request: LoginRequest) = api.login(request)

    suspend fun register(request: RegisterRequest) = api.register(request)
}
