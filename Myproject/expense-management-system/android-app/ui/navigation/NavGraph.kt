package com.expenseapp.ui.navigation

import androidx.compose.runtime.Composable
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import com.expenseapp.ui.screen.auth.LoginScreen
import com.expenseapp.ui.screen.expense.ExpenseScreen

object Routes {
	const val LOGIN = "login"
	const val EXPENSES = "expenses"
}

@Composable
fun AppNavGraph(startDestination: String = Routes.LOGIN, navController: NavHostController = rememberNavController()) {
	NavHost(navController = navController, startDestination = startDestination) {
		composable(Routes.LOGIN) {
			LoginScreen(navController = navController)
		}
		composable(Routes.EXPENSES) {
			ExpenseScreen()
		}
	}
}
