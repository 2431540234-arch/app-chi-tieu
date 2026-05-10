package com.expenseapp.data.storage

import android.content.Context
import androidx.datastore.preferences.core.Preferences
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.preferencesKey
import androidx.datastore.preferences.preferencesDataStore
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.map

class SecureStorage(private val context: Context) {
    companion object {
        private val Context.dataStore by preferencesDataStore("app_prefs")
        private val KEY_TOKEN = preferencesKey<String>("auth_token")
    }

    suspend fun saveToken(token: String) {
        context.dataStore.edit { prefs ->
            prefs[KEY_TOKEN] = token
        }
    }

    suspend fun clearToken() {
        context.dataStore.edit { prefs ->
            prefs.remove(KEY_TOKEN)
        }
    }

    fun getTokenFlow(): Flow<String?> = context.dataStore.data.map { prefs ->
        prefs[KEY_TOKEN]
    }
}
