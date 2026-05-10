package com.expenseapp.ui.screen.auth

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.expenseapp.data.api.LoginRequest
import com.expenseapp.data.repository.AuthRepository
import com.expenseapp.data.storage.SecureStorage
import android.app.Application
import androidx.lifecycle.AndroidViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.launch

sealed interface LoginUiState {
    object Idle : LoginUiState
    object Loading : LoginUiState
    data class Success(val token: String) : LoginUiState
    data class Error(val message: String) : LoginUiState
}

class LoginViewModel(
    app: Application,
    private val repo: AuthRepository = AuthRepository(),
    private val storage: SecureStorage = SecureStorage(app.applicationContext)
) : AndroidViewModel(app) {
    private val _uiState = MutableStateFlow<LoginUiState>(LoginUiState.Idle)
    val uiState: StateFlow<LoginUiState> = _uiState

    fun login(username: String, password: String) {
        viewModelScope.launch {
            _uiState.value = LoginUiState.Loading
            try {
                val resp = repo.login(LoginRequest(username, password))
                // save token
                resp.token.takeIf { it.isNotBlank() }?.let { storage.saveToken(it) }
                _uiState.value = LoginUiState.Success(resp.token)
            } catch (e: Exception) {
                _uiState.value = LoginUiState.Error(e.message ?: "Login failed")
            }
        }
    }
}
