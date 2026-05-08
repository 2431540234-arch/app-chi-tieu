# Expense Management System - Database Architecture & Design Document

## 1. BUSINESS ANALYSIS

### 1.1 System Overview
A personal expense management system designed for mobile (Kotlin Android) users to track income/expenses, manage budgets, categorize transactions, and generate financial insights.

### 1.2 Key Features & Requirements

#### Authentication & User Management
- User registration and JWT-based authentication
- Secure password storage (BCrypt)
- Multi-device login support
- User profile management
- Account deletion with data cleanup
- Session management

#### Expense & Income Tracking
- Record expenses with date, amount, category, description
- Record income sources
- Attachment support (receipts, invoices)
- Transaction status tracking (pending, confirmed, reconciled)
- Recurring transactions
- Split expenses

#### Category Management
- Pre-defined categories
- Custom user-defined categories
- Category budgeting
- Category-wise statistics
- Hierarchical categories (optional)

#### Budget & Planning
- Monthly/custom period budgets
- Category-wise budget allocation
- Budget alerts and notifications
- Budget vs actual tracking
- Historical budget analysis

#### Statistics & Reporting
- Daily/Weekly/Monthly/Yearly summaries
- Category-wise breakdown
- Spending trends
- Income distribution
- Savings analytics

#### Notifications & Reminders
- Budget threshold alerts
- Recurring transaction reminders
- Custom notifications
- Notification preferences

#### Transaction Management
- Search and filter capabilities
- Sort by date, amount, category
- Bulk operations
- Soft delete support
- Transaction history and audit trail

#### Payment Methods
- Multiple payment methods (cash, card, bank transfer, etc.)
- Default payment method
- Payment method statistics

---

## 2. FUNCTIONAL MODULES

### 2.1 Module Breakdown

1. **Authentication Module**
   - User registration
   - Login/Logout
   - JWT token management
   - Password reset
   - Multi-factor authentication (future)

2. **User Management Module**
   - Profile management
   - Settings/Preferences
   - Account security
   - Data export/backup
   - Account deletion

3. **Transaction Management Module**
   - Expense tracking
   - Income tracking
   - Recurring transactions
   - Transaction status management
   - Split expenses

4. **Category Management Module**
   - Category CRUD
   - Category hierarchy
   - Category budgets
   - Category statistics

5. **Budget Management Module**
   - Budget creation/update
   - Budget tracking
   - Budget alerts
   - Spending analysis

6. **Payment Methods Module**
   - Payment method management
   - Method statistics
   - Default method handling

7. **Notification Management Module**
   - Notification preferences
   - Alert triggers
   - Notification history

8. **Reporting Module**
   - Transaction summaries
   - Statistical reports
   - Export functionality

---

## 3. DATABASE DESIGN PRINCIPLES

### 3.1 Normalization Strategy
- **3NF (Third Normal Form)** compliant for core entities
- Minimal denormalization for performance optimization
- Separation of concerns through proper entity design
- Avoidance of data duplication

### 3.2 Scalability Considerations
- Partition-ready design for future scalability
- Efficient indexing for common queries
- Optimized for pagination and filtering
- Support for archiving old data

### 3.3 Data Integrity
- Foreign key constraints with appropriate cascade rules
- Unique constraints where needed
- Not-null constraints for required fields
- Check constraints for valid values

### 3.4 Audit Trail
- Soft delete (logical deletion) for data retention
- Audit timestamps (created_at, updated_at)
- User tracking (created_by, updated_by)
- Transaction history preservation

---

## 4. ENTITY & RELATIONSHIP DESIGN

### 4.1 Core Entities

#### 1. users
- Primary user account information
- Authentication credentials
- Account status and verification
- Soft delete support

#### 2. user_preferences
- Settings and preferences per user
- Currency, language, date format
- Notification preferences
- Theme preferences

#### 3. categories
- Expense/Income categories
- User-defined custom categories
- Category type (expense/income)
- Category icons and colors

#### 4. budget_categories
- Budget allocation per category
- Period-wise budgets
- Alert thresholds

#### 5. transactions
- Core transaction records
- Amount, date, status
- Category reference
- User reference
- Payment method reference

#### 6. payment_methods
- Payment method definitions
- Type (cash, card, bank transfer, etc.)
- Default method per user
- Active/Inactive status

#### 7. recurring_transactions
- Recurring expense/income definitions
- Frequency (daily, weekly, monthly, yearly)
- Next occurrence date
- Last executed date

#### 8. transaction_attachments
- File references for receipts/invoices
- File metadata

#### 9. notifications
- Notification records
- Type and status
- Delivery tracking

#### 10. audit_logs
- Audit trail for sensitive operations
- Change tracking

---

## 5. RELATIONSHIP MAPPING

### 5.1 One-to-Many (1:N)
- User → Transactions
- User → Categories
- User → Budget Categories
- User → Payment Methods
- User → Recurring Transactions
- User → Notifications
- Category → Transactions
- Payment Method → Transactions
- Recurring Transaction → Transactions

### 5.2 One-to-One (1:1)
- User → User Preferences
- User → Account Settings

### 5.3 Many-to-One (M:1)
- Transaction → User
- Transaction → Category
- Transaction → Payment Method

---

## 6. RELATIONSHIP EXPLANATIONS

### User Management Relationships
- **users (1) → (N) transactions**: Each user creates multiple transactions
- **users (1) → (N) categories**: Users can have custom categories
- **users (1) → (1) user_preferences**: One preference set per user
- **users (1) → (N) payment_methods**: Users manage multiple payment methods

### Transaction Relationships
- **transactions (N) → (1) users**: Many transactions belong to one user
- **transactions (N) → (1) categories**: Many transactions can use same category
- **transactions (N) → (1) payment_methods**: Multiple transactions via one method
- **transactions (1) → (N) transaction_attachments**: Transaction can have multiple attachments
- **transactions (N) → (1) recurring_transactions**: Transaction linked to recurring definition

### Budget Relationships
- **budget_categories (N) → (1) users**: User defines multiple budgets
- **budget_categories (N) → (1) categories**: Budget set per category

---

## 7. CASCADE & FETCH STRATEGIES

### Cascade Strategies
- **DELETE on users**: Cascade to transactions, categories, payment_methods, recurring_transactions
- **DELETE on categories**: SET NULL on transactions
- **DELETE on payment_methods**: SET NULL on transactions
- **DELETE on recurring_transactions**: DELETE linked transactions

### Fetch Strategies
- **users**: LAZY (fetch preferences on demand)
- **transactions**: LAZY (fetch attachments on demand)
- **categories**: EAGER (needed for dropdown lists)
- **payment_methods**: EAGER (needed for transaction creation)

---

## 8. INDEX OPTIMIZATION STRATEGY

### Composite Indexes
- **transactions**: (user_id, deleted_at, transaction_date DESC)
- **transactions**: (user_id, category_id, transaction_date)
- **transactions**: (user_id, payment_method_id, transaction_date)
- **recurring_transactions**: (user_id, is_active, next_occurrence_date)
- **notifications**: (user_id, is_read, created_at DESC)

### Single Column Indexes
- **transactions.transaction_date** (TIME range queries)
- **categories.user_id** (Category filtering)
- **payment_methods.user_id** (Payment method filtering)
- **budget_categories.user_id** (Budget queries)

### Search Indexes
- **transactions.description** (FULLTEXT for search)
- **categories.name** (FULLTEXT for search)

---

## 9. MOBILE API OPTIMIZATION

### Query Optimization for Android
1. **Pagination Support**
   - limit/offset parameters
   - Typical page size: 20-50 records
   - Index on (user_id, created_at) for efficient pagination

2. **Response Payload Optimization**
   - Return only necessary fields
   - Avoid N+1 query problems
   - Use JPA projections for list views
   - Compress date formats

3. **Caching Strategy**
   - Cache categories (low change frequency)
   - Cache payment methods (low change frequency)
   - Cache user preferences (low change frequency)
   - Short-lived cache for transaction summaries

4. **Filter & Search**
   - Support date range filtering
   - Category filtering
   - Payment method filtering
   - Amount range filtering
   - Full-text description search

---

## 10. AUDIT & COMPLIANCE

### Audit Columns
All main tables include:
- **created_at**: Auto-set on insert
- **updated_at**: Auto-set on insert/update
- **deleted_at**: NULL for active records (soft delete)
- **created_by**: User ID who created record
- **updated_by**: User ID who last updated

### Data Retention
- Soft delete keeps data for compliance
- Hard delete after retention period (configurable)
- Audit logs for sensitive operations

---

## 11. SECURITY CONSIDERATIONS

1. **User Isolation**
   - All queries filtered by user_id
   - No cross-user data access
   - Multi-tenant architecture

2. **Password Security**
   - BCrypt hashing (no plain text storage)
   - Salt generation automatic

3. **Token Management**
   - JWT tokens with expiration
   - Refresh token support
   - Token revocation support

4. **Sensitive Fields**
   - Passwords hashed
   - Account numbers encrypted
   - PII protected

---

## 12. FUTURE EXTENSIBILITY

### Design for Growth
1. **Shared Expenses** (future)
   - Transaction sharing with other users
   - Settlement tracking
   - Group budgets

2. **Investment Tracking** (future)
   - Portfolio management
   - Stock tracking
   - Returns calculation

3. **Bill Payment Automation** (future)
   - Automatic bill tracking
   - Payment reminders
   - Bill category

4. **Advanced Analytics** (future)
   - Spending predictions
   - Category recommendations
   - Financial goals tracking

5. **Bank Integration** (future)
   - Direct bank connection
   - Automatic transaction import
   - Balance sync

---

## 13. PERFORMANCE METRICS

### Expected Query Performance
- Transaction list pagination: < 100ms
- Category summary: < 200ms
- Monthly report generation: < 500ms
- Search operations: < 150ms

### Database Settings
- Connection pool size: 10-20
- Query timeout: 5 seconds
- Max result set size: 10000 rows

---

## 14. DATA VOLUME ASSUMPTIONS

### Estimated Rows (per 1000 active users)
- **users**: 1,000
- **transactions**: 100,000 (100 per user/year)
- **categories**: 5,000 (5 custom per user)
- **payment_methods**: 3,000 (3 per user)
- **notifications**: 50,000 (50 per user)

### Storage Estimate
- ~500MB for 1000 active users (1 year of data)
- Scales linearly with users and transaction volume

---


