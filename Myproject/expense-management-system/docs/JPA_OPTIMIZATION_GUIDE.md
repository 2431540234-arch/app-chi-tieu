# Spring Data JPA Repository Optimization Guide

## 1. REPOSITORY INTERFACE PATTERNS

### 1.1 Core Repositories

All repositories should extend `JpaRepository<Entity, ID>` for standard CRUD operations:

```java
@Repository
public interface TransactionRepository extends JpaRepository<Transaction, Long> {
    // Custom query methods
}
```

### 1.2 Pagination Support

Always paginate list queries to prevent memory issues:

```java
Page<Transaction> findByUserIdAndDeletedAtIsNull(
    Long userId, 
    Pageable pageable
);
```

**Typical pagination in Android:**
```
PageRequest.of(pageNumber, 20, Sort.by(Sort.Direction.DESC, "transactionDate"))
```

---

## 2. QUERY OPTIMIZATION STRATEGIES

### 2.1 Prevent N+1 Query Problems

**Problem:** Loading 100 transactions triggers 100 additional queries to load categories
**Solution:** Use @Query with JOIN FETCH or EAGER loading

```java
@Query("SELECT DISTINCT t FROM Transaction t " +
       "LEFT JOIN FETCH t.category " +
       "LEFT JOIN FETCH t.paymentMethod " +
       "WHERE t.user.id = :userId " +
       "AND t.deletedAt IS NULL " +
       "AND t.transactionDate BETWEEN :startDate AND :endDate")
List<Transaction> findUserTransactionsOptimized(
    @Param("userId") Long userId,
    @Param("startDate") LocalDate startDate,
    @Param("endDate") LocalDate endDate,
    Pageable pageable
);
```

### 2.2 Projection Queries for List Views

Return only necessary fields for list displays:

```java
// Define projection interface
public interface TransactionSummaryProjection {
    Long getId();
    BigDecimal getAmount();
    String getDescription();
    LocalDate getTransactionDate();
}

// Repository method
@Query("SELECT t.id as id, t.amount as amount, t.description as description, " +
       "t.transactionDate as transactionDate " +
       "FROM Transaction t " +
       "WHERE t.user.id = :userId AND t.deletedAt IS NULL")
List<TransactionSummaryProjection> findTransactionSummaries(
    @Param("userId") Long userId,
    Pageable pageable
);
```

### 2.3 Dynamic Queries with Specifications

For complex filtering scenarios:

```java
// Specification for flexible filtering
public class TransactionSpecification {
    public static Specification<Transaction> byUserAndDateRange(
            Long userId, LocalDate startDate, LocalDate endDate) {
        return (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();
            predicates.add(cb.equal(root.get("user").get("id"), userId));
            predicates.add(cb.isNull(root.get("deletedAt")));
            if (startDate != null) {
                predicates.add(cb.greaterThanOrEqualTo(root.get("transactionDate"), startDate));
            }
            if (endDate != null) {
                predicates.add(cb.lessThanOrEqualTo(root.get("transactionDate"), endDate));
            }
            return cb.and(predicates.toArray(new Predicate[0]));
        };
    }
}

// Repository method
Page<Transaction> findAll(Specification<Transaction> spec, Pageable pageable);
```

### 2.4 Full-Text Search

For description/name searching:

```java
@Query(value = "SELECT * FROM transactions t " +
       "WHERE t.user_id = :userId " +
       "AND DELETE_AT IS NULL " +
       "AND MATCH(t.description) AGAINST(:searchTerm IN BOOLEAN MODE)",
       nativeQuery = true)
Page<Transaction> searchTransactions(
    @Param("userId") Long userId,
    @Param("searchTerm") String searchTerm,
    Pageable pageable
);
```

---

## 3. BATCH OPERATIONS

### 3.1 Save Multiple Records

```java
// Instead of saving in loop:
// BAD: transactions.forEach(transactionRepository::save);

// DO THIS: Batch save
List<Transaction> savedTransactions = transactionRepository.saveAll(transactions);
```

### 3.2 Bulk Delete

```java
@Repository
public interface TransactionRepository extends JpaRepository<Transaction, Long> {
    @Modifying
    @Query("UPDATE Transaction t SET t.deletedAt = CURRENT_TIMESTAMP " +
           "WHERE t.id IN :ids AND t.userId = :userId")
    void softDeleteBatch(
        @Param("ids") List<Long> ids,
        @Param("userId") Long userId
    );
}
```

---

## 4. SOFT DELETE QUERIES

All queries must filter `deleted_at IS NULL`:

```java
@Query("SELECT t FROM Transaction t " +
       "WHERE t.user.id = :userId " +
       "AND t.deletedAt IS NULL")
List<Transaction> findActiveTransactions(@Param("userId") Long userId);
```

**Use Hibernate's @SoftDelete for automatic filtering:**

```java
@SoftDelete(columnName = "deleted_at")
public class Transaction {
    // ...
}
```

---

## 5. RECOMMENDED REPOSITORY METHODS

### TransactionRepository

```java
@Repository
public interface TransactionRepository extends JpaRepository<Transaction, Long>, JpaSpecificationExecutor<Transaction> {
    
    // List with pagination and eager loading
    @Query("SELECT DISTINCT t FROM Transaction t " +
           "LEFT JOIN FETCH t.category " +
           "LEFT JOIN FETCH t.paymentMethod " +
           "WHERE t.user.id = :userId " +
           "AND t.deletedAt IS NULL " +
           "ORDER BY t.transactionDate DESC")
    Page<Transaction> findByUserIdOrderByDateDesc(
        @Param("userId") Long userId,
        Pageable pageable
    );
    
    // Date range query
    @Query("SELECT DISTINCT t FROM Transaction t " +
           "LEFT JOIN FETCH t.category " +
           "WHERE t.user.id = :userId " +
           "AND t.deletedAt IS NULL " +
           "AND t.transactionDate BETWEEN :startDate AND :endDate")
    List<Transaction> findByUserAndDateRange(
        @Param("userId") Long userId,
        @Param("startDate") LocalDate startDate,
        @Param("endDate") LocalDate endDate
    );
    
    // Category filter
    Page<Transaction> findByUserIdAndCategoryIdAndDeletedAtIsNull(
        Long userId,
        Long categoryId,
        Pageable pageable
    );
    
    // Payment method filter
    Page<Transaction> findByUserIdAndPaymentMethodIdAndDeletedAtIsNull(
        Long userId,
        Long paymentMethodId,
        Pageable pageable
    );
    
    // Summary statistics
    @Query("SELECT SUM(t.amount) FROM Transaction t " +
           "WHERE t.user.id = :userId " +
           "AND t.type = :type " +
           "AND t.deletedAt IS NULL " +
           "AND t.transactionDate BETWEEN :startDate AND :endDate")
    BigDecimal sumByUserTypeAndDateRange(
        @Param("userId") Long userId,
        @Param("type") String type,
        @Param("startDate") LocalDate startDate,
        @Param("endDate") LocalDate endDate
    );
    
    // Search
    @Query(value = "SELECT * FROM transactions t " +
           "WHERE t.user_id = :userId " +
           "AND t.deleted_at IS NULL " +
           "AND MATCH(t.description) AGAINST(:searchTerm IN BOOLEAN MODE)",
           nativeQuery = true)
    Page<Transaction> search(
        @Param("userId") Long userId,
        @Param("searchTerm") String searchTerm,
        Pageable pageable
    );
}
```

### CategoryRepository

```java
@Repository
public interface CategoryRepository extends JpaRepository<Expense, Long> {
    
    // Get all categories for user
    @Query("SELECT c FROM Expense c " +
           "WHERE c.user.id = :userId " +
           "AND c.type = :type " +
           "AND c.deletedAt IS NULL " +
           "ORDER BY c.displayOrder ASC")
    List<Expense> findByUserIdAndType(
        @Param("userId") Long userId,
        @Param("type") String type
    );
    
    // Check if name exists
    boolean existsByUserIdAndNameAndDeletedAtIsNull(Long userId, String name);
}
```

### PaymentMethodRepository

```java
@Repository
public interface PaymentMethodRepository extends JpaRepository<PaymentMethod, Long> {
    
    // Get all active payment methods
    @Query("SELECT pm FROM PaymentMethod pm " +
           "WHERE pm.user.id = :userId " +
           "AND pm.isActive = TRUE " +
           "AND pm.deletedAt IS NULL")
    List<PaymentMethod> findActiveByUserId(@Param("userId") Long userId);
    
    // Get default payment method
    @Query("SELECT pm FROM PaymentMethod pm " +
           "WHERE pm.user.id = :userId " +
           "AND pm.isDefault = TRUE " +
           "AND pm.deletedAt IS NULL")
    Optional<PaymentMethod> findDefaultByUserId(@Param("userId") Long userId);
}
```

### BudgetCategoryRepository

```java
@Repository
public interface BudgetCategoryRepository extends JpaRepository<BudgetCategory, Long> {
    
    // Get budgets for specific month
    @Query("SELECT b FROM BudgetCategory b " +
           "WHERE b.user.id = :userId " +
           "AND b.year = :year " +
           "AND b.month = :month " +
           "AND b.deletedAt IS NULL")
    List<BudgetCategory> findMonthlyBudgets(
        @Param("userId") Long userId,
        @Param("year") Integer year,
        @Param("month") Integer month
    );
}
```

### RecurringTransactionRepository

```java
@Repository
public interface RecurringTransactionRepository extends JpaRepository<RecurringTransaction, Long> {
    
    // Get next due transactions
    @Query("SELECT rt FROM RecurringTransaction rt " +
           "WHERE rt.user.id = :userId " +
           "AND rt.isActive = TRUE " +
           "AND rt.nextOccurrenceDate <= CURRENT_DATE " +
           "AND (rt.endDate IS NULL OR rt.endDate >= CURRENT_DATE) " +
           "AND rt.deletedAt IS NULL")
    List<RecurringTransaction> findDueTransactions(@Param("userId") Long userId);
}
```

---

## 6. CACHING STRATEGIES

### 6.1 Cache Configuration

```java
@Configuration
@EnableCaching
public class CacheConfig {
    
    @Bean
    public CacheManager cacheManager() {
        return new ConcurrentMapCacheManager(
            "categories",
            "paymentMethods",
            "userPreferences",
            "budgetSummary"
        );
    }
}
```

### 6.2 Cacheable Operations

```java
@Service
public class CategoryService {
    
    @Cacheable(value = "categories", key = "'user_' + #userId + '_' + #type")
    public List<Category> getUserCategories(Long userId, String type) {
        return categoryRepository.findByUserIdAndType(userId, type);
    }
    
    @CacheEvict(value = "categories", key = "'user_' + #userId + '_*'", allEntries = true)
    public Category createCategory(Long userId, CategoryRequest request) {
        // Create and return
    }
}
```

---

## 7. PERFORMANCE TUNING

### 7.1 Query Timeout

```properties
spring.jpa.properties.hibernate.query.in_clause_parameter_padding=true
spring.jpa.properties.hibernate.jdbc.fetch_size=50
spring.jpa.properties.hibernate.jdbc.batch_size=20
```

### 7.2 Connection Pooling

```properties
spring.datasource.hikari.maximum-pool-size=20
spring.datasource.hikari.minimum-idle=5
spring.datasource.hikari.connection-timeout=30000
```

### 7.3 Lazy Loading Best Practices

```java
// ✓ GOOD: Use JOIN FETCH in query
@Query("SELECT t FROM Transaction t " +
       "LEFT JOIN FETCH t.category " +
       "WHERE t.id = :id")
Optional<Transaction> findByIdWithCategory(@Param("id") Long id);

// ✗ BAD: Too many associations loaded
@Entity
public class Transaction {
    @OneToMany(fetch = FetchType.EAGER)  // Only for truly needed collections
    private Set<TransactionAttachment> attachments;
}
```

---

## 8. ANDROID API OPTIMIZATION

### 8.1 Typical Android Query Pattern

```java
// From Android client
PageRequest pageRequest = PageRequest.of(0, 20, 
    Sort.by(Sort.Direction.DESC, "transactionDate"));

Page<TransactionResponse> transactions = 
    transactionService.getUserTransactions(userId, pageRequest);

// Response payload optimized for mobile:
// - Only 20 records per request
// - Lightweight embedded objects (category, payment method)
// - No deep nested relationships
// - Minimal JSON payload
```

### 8.2 Response Size Optimization

```java
// Size comparison:
// Without projection: ~2KB per transaction (with all nested objects)
// With projection: ~500 bytes per transaction (20 records = 10KB)
// Result: 4x reduction in network payload
```

---

## 9. INDEX USAGE QUERIES

### 9.1 Composite Indexes

```sql
-- Index on (user_id, transaction_date DESC, deleted_at)
-- Used by: findByUserIdOrderByDateDesc()

-- Index on (user_id, category_id, transaction_date DESC)
-- Used by: findByUserIdAndCategoryId()

-- Index on (user_id, deleted_at, transaction_date DESC)
-- Used by: All user transaction queries with soft delete
```

### 9.2 EXPLAIN Query Plans

```sql
EXPLAIN SELECT * FROM transactions 
WHERE user_id = 1 
AND deleted_at IS NULL 
ORDER BY transaction_date DESC 
LIMIT 20;

-- Should use: idx_user_delete_date index
```

---

## 10. COMMON PITFALLS

### ❌ Avoid:
1. Loading entire transaction list without pagination
2. Lazy loading in loops (N+1 queries)
3. Fetching child collections eagerly by default
4. Not using projections for list views
5. No soft delete filters in queries
6. Unnecessary stored procedures
7. Not using batch operations for bulk inserts

### ✓ Do:
1. Always paginate list queries
2. Use JOIN FETCH for eager loaded relationships
3. Use projections for lightweight responses
4. Filter by user_id in every query
5. Include deleted_at IS NULL in every query
6. Cache static data (categories, payment methods)
7. Use batch operations for multiple saves/deletes

---


