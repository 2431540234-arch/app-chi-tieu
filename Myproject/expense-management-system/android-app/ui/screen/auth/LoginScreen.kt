package com.expenseapp.ui.screen.auth

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.navigation.NavHostController
import androidx.navigation.compose.rememberNavController
import com.expenseapp.data.storage.SecureStorage
import kotlinx.coroutines.flow.collectLatest
import androidx.compose.runtime.livedata.observeAsState
import com.expenseapp.ui.navigation.Routes

@Composable
fun LoginScreen(
    viewModel: LoginViewModel = androidx.lifecycle.viewmodel.compose.viewModel(),
    navController: NavHostController = rememberNavController()
) {
    val state by viewModel.uiState.collectAsState()
    val context = androidx.compose.ui.platform.LocalContext.current
    val storage = remember { SecureStorage(context) }

    // Auto-navigate if token exists
    LaunchedEffect(storage) {
        storage.getTokenFlow().collectLatest { token ->
            if (!token.isNullOrBlank()) {
                navController.navigate(Routes.EXPENSES) {
                    popUpTo(Routes.LOGIN) { inclusive = true }
                }
            }
        }
    }
    var username by remember { mutableStateOf("") }
    var password by remember { mutableStateOf("") }

    Column(modifier = Modifier.padding(16.dp)) {
        OutlinedTextField(
            value = username,
            onValueChange = { username = it },
            label = { Text("Username") },
            modifier = Modifier.fillMaxWidth()
        )

        OutlinedTextField(
            value = password,
            onValueChange = { password = it },
            label = { Text("Password") },
            modifier = Modifier.fillMaxWidth()
        )

        Button(
            onClick = { viewModel.login(username, password) },
            modifier = Modifier.padding(top = 12.dp)
        ) {
            Text("Login")
        }

        when (state) {
            is LoginUiState.Idle -> {}
            is LoginUiState.Loading -> Text("Logging in...", modifier = Modifier.padding(top = 8.dp))
            is LoginUiState.Success -> {
                Text("Login success", modifier = Modifier.padding(top = 8.dp))
                LaunchedEffect(state) {
                    navController.navigate(Routes.EXPENSES) {
                        popUpTo(Routes.LOGIN) { inclusive = true }
                    }
                }
            }
            is LoginUiState.Error -> Text((state as LoginUiState.Error).message, modifier = Modifier.padding(top = 8.dp))
        }
    }
}
