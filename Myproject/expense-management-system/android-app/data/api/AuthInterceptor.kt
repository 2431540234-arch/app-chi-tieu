package com.expenseapp.data.api

import okhttp3.Interceptor
import okhttp3.Response

object TokenHolder {
    var token: String? = null
}

class AuthInterceptor : Interceptor {
    override fun intercept(chain: Interceptor.Chain): Response {
        val originalRequest = chain.request()
        val requestBuilder = originalRequest.newBuilder()
        
        TokenHolder.token?.let {
            requestBuilder.header("Authorization", "Bearer $it")
        }
        
        return chain.proceed(requestBuilder.build())
    }
}
