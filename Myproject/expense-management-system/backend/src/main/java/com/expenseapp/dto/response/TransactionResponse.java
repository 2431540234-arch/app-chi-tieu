package com.expenseapp.dto.response;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import lombok.*;

/**
 * TransactionResponse DTO - Response object for transaction data in API
 * Optimized for mobile clients with lightweight structure
 */

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class TransactionResponse {
    
    private Long id;
    private Long userId;
    private BigDecimal amount;
    private String type; // EXPENSE, INCOME
    private LocalDate transactionDate;
    private String description;
    private String status; // PENDING, CONFIRMED, RECONCILED, CANCELLED
    private String tags;
    
    // Category info (eager loaded)
    private CategoryInfo category;
    
    // Payment method info (eager loaded)
    private PaymentMethodInfo paymentMethod;
    
    // Attachment count (not attachment details)
    private Integer attachmentCount;
    
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    
    /**
     * Lightweight category info
     */
    @Getter
    @Setter
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class CategoryInfo {
        private Long id;
        private String name;
        private String icon;
        private String color;
    }
    
    /**
     * Lightweight payment method info
     */
    @Getter
    @Setter
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class PaymentMethodInfo {
        private Long id;
        private String name;
        private String type;
    }
}

