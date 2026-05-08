-- ============================================================================

-- EXPENSE MANAGEMENT SYSTEM - MySQL Database Schema

-- Version: 1.0

-- Created: 2026-05-07

-- Description: Production-ready schema for Spring Boot + Kotlin Android app

-- ============================================================================



-- Set character set and collation

SET NAMES utf8mb4;

SET CHARACTER SET utf8mb4;

SET COLLATION_CONNECTION = utf8mb4_unicode_ci;



-- Create database

CREATE DATABASE IF NOT EXISTS expense_db

CHARACTER SET utf8mb4

COLLATE utf8mb4_unicode_ci;



USE expense_db;



-- ============================================================================

-- TABLE: users

-- Description: Core user account information

-- ============================================================================

-- ============================================================================
-- TABLE: users
-- Description: Production-ready users table
-- Optimized for:
-- - Spring Boot + JPA
-- - Kotlin Android
-- - Offline-first sync
-- - Soft delete
-- - Security
-- - Scalability
-- ============================================================================

CREATE TABLE users (

    -- =====================================================================
    -- PRIMARY KEY
    -- =====================================================================

    id BIGINT PRIMARY KEY AUTO_INCREMENT,

    -- =====================================================================
    -- OFFLINE-FIRST SYNC
    -- =====================================================================

    -- UUID for mobile sync
    sync_id BINARY(16) NOT NULL UNIQUE,

    -- Sync version for conflict resolution
    sync_version BIGINT DEFAULT 1,

    -- Last sync timestamp
    last_synced_at TIMESTAMP NULL,

    -- =====================================================================
    -- AUTHENTICATION
    -- =====================================================================

    email VARCHAR(255) NOT NULL,

    -- Store BCrypt / Argon2 hash
    password_hash VARCHAR(255) NOT NULL,

    -- =====================================================================
    -- PROFILE
    -- =====================================================================

    first_name VARCHAR(100),

    last_name VARCHAR(100),

    phone VARCHAR(20),

    avatar_url VARCHAR(500),

    date_of_birth DATE,

    country_code VARCHAR(5),

    -- =====================================================================
    -- ACCOUNT STATUS
    -- =====================================================================

    is_active BOOLEAN DEFAULT TRUE,

    is_verified BOOLEAN DEFAULT FALSE,

    -- =====================================================================
    -- EMAIL VERIFICATION
    -- =====================================================================

    verification_token VARCHAR(255),

    verification_token_expiry TIMESTAMP NULL,

    -- =====================================================================
    -- SECURITY
    -- =====================================================================

    failed_login_attempts INT DEFAULT 0,

    locked_until TIMESTAMP NULL,

    last_login_at TIMESTAMP NULL,

    password_changed_at TIMESTAMP NULL,

    refresh_token_version INT DEFAULT 0,

    -- =====================================================================
    -- AUDIT
    -- =====================================================================

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    -- =====================================================================
    -- SOFT DELETE
    -- =====================================================================

    deleted_at TIMESTAMP NULL,

    -- Fix UNIQUE + soft delete issue
    -- Active record = 0
    -- Deleted record = id
    deleted_id BIGINT DEFAULT 0,

    -- =====================================================================
    -- OPTIONAL AUDIT RELATIONSHIPS
    -- =====================================================================

    created_by BIGINT NULL,

    updated_by BIGINT NULL,

    -- =====================================================================
    -- FOREIGN KEYS
    -- =====================================================================

    CONSTRAINT fk_users_created_by
        FOREIGN KEY (created_by)
        REFERENCES users(id)
        ON DELETE SET NULL,

    CONSTRAINT fk_users_updated_by
        FOREIGN KEY (updated_by)
        REFERENCES users(id)
        ON DELETE SET NULL,

    -- =====================================================================
    -- UNIQUE CONSTRAINTS
    -- =====================================================================

    -- Fix soft delete duplicate email issue
    CONSTRAINT uk_users_email
        UNIQUE KEY (email, deleted_id),

    -- =====================================================================
    -- CHECK CONSTRAINTS
    -- =====================================================================

    CONSTRAINT chk_email_format
        CHECK (
            email LIKE '%@%.%'
        ),

    CONSTRAINT chk_failed_login_attempts
        CHECK (
            failed_login_attempts >= 0
        ),

    CONSTRAINT chk_refresh_token_version
        CHECK (
            refresh_token_version >= 0
        ),

    CONSTRAINT chk_country_code
        CHECK (
            country_code IS NULL
            OR CHAR_LENGTH(country_code) BETWEEN 2 AND 5
        ),

    -- =====================================================================
    -- INDEXES
    -- =====================================================================

    -- Login query optimization
    INDEX idx_users_email (
        email
    ),

    -- Active users filtering
    INDEX idx_users_active (
        is_active,
        deleted_at
    ),

    -- Verified users
    INDEX idx_users_verified (
        is_verified
    ),

    -- Sync optimization
    INDEX idx_users_sync (
        last_synced_at
    ),

    -- Audit sorting
    INDEX idx_users_created_at (
        created_at DESC
    ),

    -- Login analytics
    INDEX idx_users_last_login (
        last_login_at DESC
    ),

    -- Name searching
    FULLTEXT INDEX ft_users_name (
        first_name,
        last_name
    )

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;



-- ============================================================================

-- TABLE: user_preferences

-- Description: User settings and preferences

-- ============================================================================

-- ============================================================================
-- TABLE: user_preferences
-- Description: Production-ready user settings/preferences table
-- Optimized for:
-- - Spring Boot + JPA
-- - Kotlin Android
-- - Offline-first sync
-- - Mobile personalization
-- - Multi-language / multi-currency
-- ============================================================================

CREATE TABLE user_preferences (

    -- =====================================================================
    -- PRIMARY KEY
    -- =====================================================================

    id BIGINT PRIMARY KEY AUTO_INCREMENT,

    -- =====================================================================
    -- OFFLINE-FIRST SYNC
    -- =====================================================================

    -- UUID for sync across devices
    sync_id BINARY(16) NOT NULL UNIQUE,

    -- Sync version for conflict resolution
    sync_version BIGINT DEFAULT 1,

    -- Last sync timestamp
    last_synced_at TIMESTAMP NULL,

    -- =====================================================================
    -- RELATIONSHIP
    -- =====================================================================

    user_id BIGINT NOT NULL,

    -- =====================================================================
    -- LOCALIZATION
    -- =====================================================================

    -- ISO 4217 currency code
    currency CHAR(3) DEFAULT 'USD',

    -- ISO language code
    language VARCHAR(10) DEFAULT 'en',

    -- Date display format
    date_format VARCHAR(20) DEFAULT 'yyyy-MM-dd',

    -- Timezone
    timezone VARCHAR(50) DEFAULT 'UTC',

    -- First day of week
    -- 1 = Monday
    -- 7 = Sunday
    first_day_of_week TINYINT DEFAULT 1,

    -- =====================================================================
    -- UI / UX SETTINGS
    -- =====================================================================

    theme VARCHAR(20) DEFAULT 'SYSTEM',

    font_scale DECIMAL(3,2) DEFAULT 1.00,

    show_decimal_places BOOLEAN DEFAULT TRUE,

    compact_mode BOOLEAN DEFAULT FALSE,

    -- =====================================================================
    -- SECURITY SETTINGS
    -- =====================================================================

    biometric_enabled BOOLEAN DEFAULT FALSE,

    pin_lock_enabled BOOLEAN DEFAULT FALSE,

    auto_lock_minutes INT DEFAULT 5,

    -- =====================================================================
    -- NOTIFICATION SETTINGS
    -- =====================================================================

    notification_email_enabled BOOLEAN DEFAULT TRUE,

    notification_push_enabled BOOLEAN DEFAULT TRUE,

    notification_sms_enabled BOOLEAN DEFAULT FALSE,

    budget_alert_enabled BOOLEAN DEFAULT TRUE,

    budget_alert_frequency VARCHAR(20) DEFAULT 'WEEKLY',

    budget_alert_percentage INT DEFAULT 80,

    recurring_transaction_reminder BOOLEAN DEFAULT TRUE,

    weekly_summary_enabled BOOLEAN DEFAULT TRUE,

    monthly_summary_enabled BOOLEAN DEFAULT TRUE,

    -- =====================================================================
    -- FINANCIAL SETTINGS
    -- =====================================================================

    auto_categorize BOOLEAN DEFAULT FALSE,

    auto_backup_enabled BOOLEAN DEFAULT TRUE,

    multi_currency_enabled BOOLEAN DEFAULT FALSE,

    rounding_mode VARCHAR(20) DEFAULT 'HALF_UP',

    -- =====================================================================
    -- AUDIT
    -- =====================================================================

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    -- =====================================================================
    -- SOFT DELETE
    -- =====================================================================

    deleted_at TIMESTAMP NULL,

    -- =====================================================================
    -- FOREIGN KEYS
    -- =====================================================================

    CONSTRAINT fk_user_pref_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    -- =====================================================================
    -- UNIQUE CONSTRAINTS
    -- =====================================================================

    -- One preference row per user
    CONSTRAINT uk_user_pref_user
        UNIQUE KEY (user_id),

    -- =====================================================================
    -- CHECK CONSTRAINTS
    -- =====================================================================

    CONSTRAINT chk_currency_format
        CHECK (
            CHAR_LENGTH(currency) = 3
        ),

    CONSTRAINT chk_budget_alert_pct
        CHECK (
            budget_alert_percentage >= 0
            AND budget_alert_percentage <= 100
        ),

    CONSTRAINT chk_first_day_of_week
        CHECK (
            first_day_of_week BETWEEN 1 AND 7
        ),

    CONSTRAINT chk_auto_lock_minutes
        CHECK (
            auto_lock_minutes >= 0
        ),

    CONSTRAINT chk_font_scale
        CHECK (
            font_scale BETWEEN 0.50 AND 3.00
        ),

    CONSTRAINT chk_theme
        CHECK (
            theme IN (
                'LIGHT',
                'DARK',
                'SYSTEM'
            )
        ),

    CONSTRAINT chk_budget_alert_frequency
        CHECK (
            budget_alert_frequency IN (
                'DAILY',
                'WEEKLY',
                'MONTHLY'
            )
        ),

    CONSTRAINT chk_rounding_mode
        CHECK (
            rounding_mode IN (
                'UP',
                'DOWN',
                'HALF_UP',
                'HALF_DOWN'
            )
        ),

    -- =====================================================================
    -- INDEXES
    -- =====================================================================

    -- Main lookup
    INDEX idx_user_pref_user_id (
        user_id
    ),

    -- Sync optimization
    INDEX idx_user_pref_sync (
        last_synced_at
    ),

    -- Theme filtering
    INDEX idx_user_pref_theme (
        theme
    ),

    -- Currency filtering
    INDEX idx_user_pref_currency (
        currency
    ),

    -- Audit sorting
    INDEX idx_user_pref_created_at (
        created_at DESC
    )

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;


-- ============================================================================

-- TABLE: categories

-- Description: Expense and income categories

-- ============================================================================

CREATE TABLE categories (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,

    -- UUID dùng cho offline-first sync mobile app
    sync_id BINARY(16) NOT NULL UNIQUE,

    user_id BIGINT NOT NULL,

    -- Không dùng ENUM để dễ maintain với Spring Boot JPA
    type VARCHAR(20) NOT NULL DEFAULT 'EXPENSE',

    name VARCHAR(100) NOT NULL,

    icon VARCHAR(50),

    -- HEX color: #FFFFFF
    color VARCHAR(7),

    description TEXT,

    is_default BOOLEAN DEFAULT FALSE,

    display_order INT DEFAULT 0,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    -- Soft delete
    deleted_at TIMESTAMP NULL,

    -- Fix UNIQUE + soft delete bug
    -- Record active = 0
    -- Record deleted = id
    deleted_id BIGINT DEFAULT 0,

    created_by BIGINT NOT NULL,

    updated_by BIGINT,

    -- =====================================================================
    -- FOREIGN KEYS
    -- =====================================================================

    CONSTRAINT fk_cat_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_cat_created_by
        FOREIGN KEY (created_by)
        REFERENCES users(id)
        ON DELETE SET NULL,

    CONSTRAINT fk_cat_updated_by
        FOREIGN KEY (updated_by)
        REFERENCES users(id)
        ON DELETE SET NULL,

    -- =====================================================================
    -- CHECK CONSTRAINTS
    -- =====================================================================

    CONSTRAINT chk_cat_type
        CHECK (type IN ('EXPENSE', 'INCOME')),

    CONSTRAINT chk_cat_color
        CHECK (
            color IS NULL
            OR color REGEXP '^#[A-Fa-f0-9]{6}$'
        ),

    -- =====================================================================
    -- UNIQUE CONSTRAINTS
    -- =====================================================================

    -- Fix soft delete duplicate issue
    CONSTRAINT uk_cat_name_user
        UNIQUE KEY (user_id, name, deleted_id),

    -- =====================================================================
    -- INDEXES
    -- =====================================================================

    -- Main query index
    INDEX idx_cat_user_type_active
        (user_id, type, deleted_at),

    -- Sorting categories
    INDEX idx_cat_user_display
        (user_id, display_order),

    -- Default categories
    INDEX idx_cat_default
        (user_id, is_default),

    -- Created date sorting
    INDEX idx_cat_created
        (created_at DESC),

    -- Search
    FULLTEXT INDEX ft_cat_name_desc
        (name, description)

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;



-- ============================================================================

-- TABLE: payment_methods

-- Description: Payment methods for transactions

-- ============================================================================

CREATE TABLE payment_methods (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,

    -- Offline-first sync support
    sync_id BINARY(16) NOT NULL UNIQUE,

    user_id BIGINT NOT NULL,

    -- Payment method display name
    name VARCHAR(100) NOT NULL,

    -- Use VARCHAR instead of ENUM for Spring Boot / JPA compatibility
    type VARCHAR(20) NOT NULL,

    -- Optional banking/card info
    account_last_digits VARCHAR(4),
    bank_name VARCHAR(100),

    -- Default & active flags
    is_default BOOLEAN DEFAULT FALSE,
    is_active BOOLEAN DEFAULT TRUE,

    -- Audit fields
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    -- Soft delete
    deleted_at TIMESTAMP NULL,

    -- Soft-delete safe unique constraint
    deleted_id BIGINT DEFAULT 0,

    -- Audit relationship
    created_by BIGINT NOT NULL,
    updated_by BIGINT,

    -- =========================
    -- FOREIGN KEYS
    -- =========================
    CONSTRAINT fk_pm_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_pm_created_by
        FOREIGN KEY (created_by)
        REFERENCES users(id)
        ON DELETE SET NULL,

    CONSTRAINT fk_pm_updated_by
        FOREIGN KEY (updated_by)
        REFERENCES users(id)
        ON DELETE SET NULL,

    -- =========================
    -- UNIQUE CONSTRAINTS
    -- =========================

    -- Prevent duplicate active names per user
    CONSTRAINT uk_pm_name_user
        UNIQUE KEY (user_id, name, deleted_id),

    -- =========================
    -- CHECK CONSTRAINTS
    -- =========================
    CONSTRAINT chk_pm_type
        CHECK (
            type IN (
                'CASH',
                'CREDIT_CARD',
                'DEBIT_CARD',
                'BANK_TRANSFER',
                'WALLET',
                'OTHER'
            )
        ),

    CONSTRAINT chk_account_last_digits
        CHECK (
            account_last_digits IS NULL
            OR account_last_digits REGEXP '^[0-9]{4}$'
        ),

    -- =========================
    -- INDEXES
    -- =========================

    -- Main query optimization
    INDEX idx_pm_user_active (
        user_id,
        is_active,
        deleted_at
    ),

    -- Filter by type
    INDEX idx_pm_type (type),

    -- Fast lookup for default payment method
    INDEX idx_pm_default (
        user_id,
        is_default,
        deleted_at
    ),

    -- Sorting by creation time
    INDEX idx_pm_created_at (
        created_at DESC
    )

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;



-- ============================================================================

-- TABLE: transactions

-- Description: Core transaction records (expenses and income)

-- ============================================================================

CREATE TABLE transactions (

    id BIGINT PRIMARY KEY AUTO_INCREMENT,

    -- Offline-first sync support
    sync_id BINARY(16) NOT NULL UNIQUE,

    -- Owner of transaction
    user_id BIGINT NOT NULL,

    -- Relationships
    category_id BIGINT NULL,
    payment_method_id BIGINT NULL,
    recurring_transaction_id BIGINT NULL,

    -- Financial data
    -- Use DECIMAL(19,4) for financial precision
    amount DECIMAL(19,4) NOT NULL,

    -- Multi-currency support
    original_amount DECIMAL(19,4) NULL,
    original_currency VARCHAR(3) NULL,
    exchange_rate DECIMAL(19,6) NULL,

    -- Use VARCHAR instead of ENUM for JPA compatibility
    type VARCHAR(20) NOT NULL DEFAULT 'EXPENSE',

    -- Use DATETIME instead of DATE
    -- Better for analytics, timezone support, sorting
    transaction_datetime DATETIME NOT NULL,

    -- Content
    description VARCHAR(500),
    notes TEXT,

    -- Transaction state
    status VARCHAR(20) DEFAULT 'CONFIRMED',

    -- Soft delete
    deleted_at TIMESTAMP NULL,

    -- Soft-delete safe unique
    deleted_id BIGINT DEFAULT 0,

    -- Audit fields
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT NOT NULL,
    updated_by BIGINT,

    -- =====================================================
    -- FOREIGN KEYS
    -- =====================================================

    CONSTRAINT fk_trans_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_trans_category
        FOREIGN KEY (category_id)
        REFERENCES categories(id)
        ON DELETE SET NULL,

    CONSTRAINT fk_trans_pm
        FOREIGN KEY (payment_method_id)
        REFERENCES payment_methods(id)
        ON DELETE SET NULL,

    CONSTRAINT fk_trans_recurring
        FOREIGN KEY (recurring_transaction_id)
        REFERENCES recurring_transactions(id)
        ON DELETE SET NULL,

    CONSTRAINT fk_trans_created_by
        FOREIGN KEY (created_by)
        REFERENCES users(id)
        ON DELETE SET NULL,

    CONSTRAINT fk_trans_updated_by
        FOREIGN KEY (updated_by)
        REFERENCES users(id)
        ON DELETE SET NULL,

    -- =====================================================
    -- CHECK CONSTRAINTS
    -- =====================================================

    CONSTRAINT chk_trans_amount
        CHECK (amount > 0),

    CONSTRAINT chk_trans_type
        CHECK (
            type IN (
                'EXPENSE',
                'INCOME'
            )
        ),

    CONSTRAINT chk_trans_status
        CHECK (
            status IN (
                'PENDING',
                'CONFIRMED',
                'RECONCILED',
                'CANCELLED'
            )
        ),

    CONSTRAINT chk_original_currency
        CHECK (
            original_currency IS NULL
            OR CHAR_LENGTH(original_currency) = 3
        ),

    CONSTRAINT chk_exchange_rate
        CHECK (
            exchange_rate IS NULL
            OR exchange_rate > 0
        ),

    -- =====================================================
    -- INDEXES
    -- =====================================================

    -- Main transaction list query
    INDEX idx_trans_user_datetime (
        user_id,
        deleted_at,
        transaction_datetime DESC
    ),

    -- Category filtering
    INDEX idx_trans_user_category_datetime (
        user_id,
        category_id,
        deleted_at,
        transaction_datetime DESC
    ),

    -- Payment method filtering
    INDEX idx_trans_user_pm_datetime (
        user_id,
        payment_method_id,
        deleted_at,
        transaction_datetime DESC
    ),

    -- Income / expense filtering
    INDEX idx_trans_user_type_datetime (
        user_id,
        type,
        deleted_at,
        transaction_datetime DESC
    ),

    -- Status filtering
    INDEX idx_trans_status (
        status
    ),

    -- Date range analytics
    INDEX idx_trans_datetime (
        transaction_datetime DESC
    ),

    -- Recurring transaction lookup
    INDEX idx_trans_recurring (
        recurring_transaction_id
    ),

    -- Fulltext search
    FULLTEXT INDEX ft_trans_description (
        description,
        notes
    )

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;



-- Add recurring_transaction foreign key after table creation

-- (prevents circular dependency during initial creation)



-- ============================================================================

-- TABLE: recurring_transactions

-- Description: Recurring expense/income definitions

-- ============================================================================

-- ============================================================================
-- TABLE: recurring_transactions
-- Description: Recurring expense/income definitions
-- Optimized for:
-- - Spring Boot + JPA
-- - Offline-first mobile sync
-- - Soft delete
-- - Financial precision
-- - Production scalability
-- ============================================================================

CREATE TABLE recurring_transactions (

    -- =====================================================================
    -- PRIMARY KEY
    -- =====================================================================

    id BIGINT PRIMARY KEY AUTO_INCREMENT,

    -- UUID for offline-first synchronization
    sync_id BINARY(16) NOT NULL UNIQUE,

    -- =====================================================================
    -- RELATIONSHIPS
    -- =====================================================================

    user_id BIGINT NOT NULL,

    category_id BIGINT NOT NULL,

    payment_method_id BIGINT NULL,

    -- =====================================================================
    -- RECURRING TRANSACTION INFO
    -- =====================================================================

    name VARCHAR(100) NOT NULL,

    -- Avoid ENUM for easier backend maintenance
    type VARCHAR(20) NOT NULL DEFAULT 'EXPENSE',

    -- Financial precision
    amount DECIMAL(19,4) NOT NULL,

    -- Recurrence pattern
    frequency VARCHAR(20) NOT NULL,

    -- =====================================================================
    -- DATE MANAGEMENT
    -- =====================================================================

    start_date DATE NOT NULL,

    end_date DATE NULL,

    next_occurrence_datetime DATETIME NOT NULL,

    last_executed_datetime DATETIME NULL,

    -- =====================================================================
    -- STATUS
    -- =====================================================================

    is_active BOOLEAN DEFAULT TRUE,

    auto_generate BOOLEAN DEFAULT TRUE,

    -- =====================================================================
    -- CONTENT
    -- =====================================================================

    notes TEXT,

    -- =====================================================================
    -- AUDIT FIELDS
    -- =====================================================================

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    -- Soft delete
    deleted_at TIMESTAMP NULL,

    -- Soft-delete safe unique support
    deleted_id BIGINT DEFAULT 0,

    created_by BIGINT NULL,

    updated_by BIGINT NULL,

    -- =====================================================================
    -- FOREIGN KEYS
    -- =====================================================================

    CONSTRAINT fk_rec_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_rec_category
        FOREIGN KEY (category_id)
        REFERENCES categories(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_rec_pm
        FOREIGN KEY (payment_method_id)
        REFERENCES payment_methods(id)
        ON DELETE SET NULL,

    CONSTRAINT fk_rec_created_by
        FOREIGN KEY (created_by)
        REFERENCES users(id)
        ON DELETE SET NULL,

    CONSTRAINT fk_rec_updated_by
        FOREIGN KEY (updated_by)
        REFERENCES users(id)
        ON DELETE SET NULL,

    -- =====================================================================
    -- CHECK CONSTRAINTS
    -- =====================================================================

    CONSTRAINT chk_rec_amount
        CHECK (amount > 0),

    CONSTRAINT chk_rec_type
        CHECK (
            type IN (
                'EXPENSE',
                'INCOME'
            )
        ),

    CONSTRAINT chk_rec_frequency
        CHECK (
            frequency IN (
                'DAILY',
                'WEEKLY',
                'BIWEEKLY',
                'MONTHLY',
                'QUARTERLY',
                'YEARLY'
            )
        ),

    CONSTRAINT chk_rec_dates
        CHECK (
            end_date IS NULL
            OR end_date >= start_date
        ),

    -- =====================================================================
    -- UNIQUE CONSTRAINTS
    -- =====================================================================

    -- Prevent duplicate recurring names
    CONSTRAINT uk_recurring_name_user
        UNIQUE KEY (
            user_id,
            name,
            deleted_id
        ),

    -- =====================================================================
    -- INDEXES
    -- =====================================================================

    -- Main recurring query
    INDEX idx_rec_user_active_next (
        user_id,
        is_active,
        deleted_at,
        next_occurrence_datetime
    ),

    -- Category filtering
    INDEX idx_rec_user_category (
        user_id,
        category_id,
        deleted_at
    ),

    -- Payment method filtering
    INDEX idx_rec_user_pm (
        user_id,
        payment_method_id,
        deleted_at
    ),

    -- Scheduler processing
    INDEX idx_rec_next_occurrence (
        next_occurrence_datetime,
        is_active,
        deleted_at
    ),

    -- Type filtering
    INDEX idx_rec_type (
        type
    ),

    -- Frequency filtering
    INDEX idx_rec_frequency (
        frequency
    ),

    -- Sorting
    INDEX idx_rec_created_at (
        created_at DESC
    ),

    -- Full-text search
    FULLTEXT INDEX ft_rec_name_notes (
        name,
        notes
    )

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;


-- ============================================================================
-- ADD FOREIGN KEY AFTER BOTH TABLES EXIST
-- Prevent circular dependency issue
-- ============================================================================

ALTER TABLE transactions
ADD CONSTRAINT fk_trans_recurring
FOREIGN KEY (recurring_transaction_id)
REFERENCES recurring_transactions(id)
ON DELETE SET NULL;


-- ============================================================================
-- TABLE: transaction_attachments
-- Description:
-- File attachments for transactions
-- (receipts, invoices, bills, screenshots, PDFs)
--
-- Optimized for:
-- - Spring Boot + JPA
-- - Android mobile app
-- - Offline-first sync
-- - Cloud storage (S3, Cloudinary, Firebase Storage)
-- - Production scalability
-- ============================================================================

CREATE TABLE transaction_attachments (

    -- =====================================================================
    -- PRIMARY KEY
    -- =====================================================================

    id BIGINT PRIMARY KEY AUTO_INCREMENT,

    -- UUID for offline synchronization
    sync_id BINARY(16) NOT NULL UNIQUE,

    -- =====================================================================
    -- RELATIONSHIPS
    -- =====================================================================

    transaction_id BIGINT NOT NULL,

    uploaded_by BIGINT NULL,

    -- =====================================================================
    -- FILE INFORMATION
    -- =====================================================================

    -- Public URL / CDN URL
    file_url VARCHAR(1000) NOT NULL,

    -- Original file name
    file_name VARCHAR(255) NOT NULL,

    -- Stored file name in server/cloud
    stored_file_name VARCHAR(255),

    -- MIME type
    file_type VARCHAR(100),

    -- File extension
    file_extension VARCHAR(20),

    -- File size in bytes
    file_size BIGINT,

    -- Optional metadata
    description VARCHAR(500),

    -- =====================================================================
    -- IMAGE / DOCUMENT METADATA
    -- =====================================================================

    image_width INT NULL,

    image_height INT NULL,

    duration_seconds INT NULL,

    -- =====================================================================
    -- SECURITY
    -- =====================================================================

    is_encrypted BOOLEAN DEFAULT FALSE,

    is_public BOOLEAN DEFAULT FALSE,

    -- =====================================================================
    -- AUDIT FIELDS
    -- =====================================================================

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    -- Soft delete
    deleted_at TIMESTAMP NULL,

    -- Soft delete safe unique support
    deleted_id BIGINT DEFAULT 0,

    -- =====================================================================
    -- FOREIGN KEYS
    -- =====================================================================

    CONSTRAINT fk_attach_transaction
        FOREIGN KEY (transaction_id)
        REFERENCES transactions(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_attach_uploaded_by
        FOREIGN KEY (uploaded_by)
        REFERENCES users(id)
        ON DELETE SET NULL,

    -- =====================================================================
    -- CHECK CONSTRAINTS
    -- =====================================================================

    CONSTRAINT chk_attach_file_size
        CHECK (
            file_size IS NULL
            OR file_size >= 0
        ),

    CONSTRAINT chk_attach_image_width
        CHECK (
            image_width IS NULL
            OR image_width > 0
        ),

    CONSTRAINT chk_attach_image_height
        CHECK (
            image_height IS NULL
            OR image_height > 0
        ),

    CONSTRAINT chk_attach_duration
        CHECK (
            duration_seconds IS NULL
            OR duration_seconds >= 0
        ),

    -- =====================================================================
    -- INDEXES
    -- =====================================================================

    -- Main transaction attachment query
    INDEX idx_attach_transaction (
        transaction_id,
        deleted_at
    ),

    -- Uploaded user lookup
    INDEX idx_attach_uploaded_by (
        uploaded_by
    ),

    -- File type filtering
    INDEX idx_attach_file_type (
        file_type
    ),

    -- Sorting newest attachments
    INDEX idx_attach_created_at (
        created_at DESC
    ),

    -- Storage optimization queries
    INDEX idx_attach_file_size (
        file_size
    ),

    -- Search by filename
    FULLTEXT INDEX ft_attach_search (
        file_name,
        description
    )

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;

-- ============================================================================

-- TABLE: budget_categories

-- Description: Budget allocation per category for specific periods

-- ============================================================================

-- ============================================================================
-- TABLE: budget_categories
-- Description:
-- Budget allocation per category
--
-- Optimized for:
-- - Spring Boot + JPA
-- - Android mobile app
-- - Budget analytics
-- - Notification scheduler
-- - Multi-period budgets
-- - Offline-first sync
-- - Production scalability
-- ============================================================================

CREATE TABLE budget_categories (

    -- =====================================================================
    -- PRIMARY KEY
    -- =====================================================================

    id BIGINT PRIMARY KEY AUTO_INCREMENT,

    -- UUID for offline synchronization
    sync_id BINARY(16) NOT NULL UNIQUE,

    -- =====================================================================
    -- RELATIONSHIPS
    -- =====================================================================

    user_id BIGINT NOT NULL,

    category_id BIGINT NOT NULL,

    -- =====================================================================
    -- BUDGET DATA
    -- =====================================================================

    -- Financial precision
    amount DECIMAL(19,4) NOT NULL,

    -- Budget period type
    -- Avoid ENUM for JPA compatibility
    period VARCHAR(20) NOT NULL DEFAULT 'MONTHLY',

    -- Used for MONTHLY / YEARLY budgets
    budget_year INT NULL,

    budget_month INT NULL,

    -- Used for CUSTOM period budgets
    start_date DATE NULL,

    end_date DATE NULL,

    -- =====================================================================
    -- ALERT SETTINGS
    -- =====================================================================

    alert_enabled BOOLEAN DEFAULT TRUE,

    alert_percentage INT DEFAULT 80,

    alert_sent_at TIMESTAMP NULL,

    last_alert_percentage_sent INT NULL,

    -- =====================================================================
    -- BUDGET STATUS
    -- =====================================================================

    is_active BOOLEAN DEFAULT TRUE,

    auto_rollover BOOLEAN DEFAULT FALSE,

    -- =====================================================================
    -- OPTIONAL NOTES
    -- =====================================================================

    notes TEXT,

    -- =====================================================================
    -- AUDIT FIELDS
    -- =====================================================================

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    -- Soft delete
    deleted_at TIMESTAMP NULL,

    -- Soft delete safe unique support
    deleted_id BIGINT DEFAULT 0,

    created_by BIGINT NULL,

    updated_by BIGINT NULL,

    -- =====================================================================
    -- FOREIGN KEYS
    -- =====================================================================

    CONSTRAINT fk_budget_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_budget_category
        FOREIGN KEY (category_id)
        REFERENCES categories(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_budget_created_by
        FOREIGN KEY (created_by)
        REFERENCES users(id)
        ON DELETE SET NULL,

    CONSTRAINT fk_budget_updated_by
        FOREIGN KEY (updated_by)
        REFERENCES users(id)
        ON DELETE SET NULL,

    -- =====================================================================
    -- CHECK CONSTRAINTS
    -- =====================================================================

    CONSTRAINT chk_budget_amount
        CHECK (amount > 0),

    CONSTRAINT chk_budget_period
        CHECK (
            period IN (
                'MONTHLY',
                'YEARLY',
                'CUSTOM'
            )
        ),

    CONSTRAINT chk_budget_alert
        CHECK (
            alert_percentage >= 0
            AND alert_percentage <= 100
        ),

    CONSTRAINT chk_budget_month
        CHECK (
            budget_month IS NULL
            OR (
                budget_month >= 1
                AND budget_month <= 12
            )
        ),

    CONSTRAINT chk_budget_year
        CHECK (
            budget_year IS NULL
            OR budget_year >= 2000
        ),

    CONSTRAINT chk_budget_dates
        CHECK (
            end_date IS NULL
            OR start_date IS NULL
            OR end_date >= start_date
        ),

    CONSTRAINT chk_last_alert_pct
        CHECK (
            last_alert_percentage_sent IS NULL
            OR (
                last_alert_percentage_sent >= 0
                AND last_alert_percentage_sent <= 100
            )
        ),

    -- =====================================================================
    -- UNIQUE CONSTRAINTS
    -- =====================================================================

    -- Prevent duplicate active budget
    CONSTRAINT uk_budget_period
        UNIQUE KEY (
            user_id,
            category_id,
            period,
            budget_year,
            budget_month,
            deleted_id
        ),

    -- =====================================================================
    -- INDEXES
    -- =====================================================================

    -- Main budget query
    INDEX idx_budget_user_active (
        user_id,
        is_active,
        deleted_at
    ),

    -- Category filtering
    INDEX idx_budget_user_category (
        user_id,
        category_id,
        deleted_at
    ),

    -- Monthly/yearly analytics
    INDEX idx_budget_period (
        period,
        budget_year,
        budget_month
    ),

    -- Alert scheduler query
    INDEX idx_budget_alert (
        alert_enabled,
        alert_sent_at,
        deleted_at
    ),

    -- Active budgets
    INDEX idx_budget_active (
        is_active,
        deleted_at
    ),

    -- Date-range custom budgets
    INDEX idx_budget_dates (
        start_date,
        end_date
    ),

    -- Sorting
    INDEX idx_budget_created_at (
        created_at DESC
    ),

    -- Search support
    FULLTEXT INDEX ft_budget_notes (
        notes
    )

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;

-- ============================================================================

-- TABLE: notifications

-- Description: System notifications and alerts

-- ============================================================================

-- ============================================================================
-- TABLE: notifications
-- Description: System notifications and alerts
-- Optimized for:
-- - Mobile push notification
-- - Offline-first sync
-- - Soft delete
-- - Notification queue processing
-- - Spring Boot + JPA compatibility
-- ============================================================================

CREATE TABLE notifications (

    id BIGINT PRIMARY KEY AUTO_INCREMENT,

    -- Offline-first sync support
    sync_id BINARY(16) NOT NULL UNIQUE,

    -- Owner of notification
    user_id BIGINT NOT NULL,

    -- Notification type
    -- Use VARCHAR instead of ENUM for better maintainability
    type VARCHAR(30) NOT NULL,

    -- Notification content
    title VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,

    -- Optional relationships
    related_transaction_id BIGINT NULL,
    related_category_id BIGINT NULL,

    -- Notification states
    is_read BOOLEAN NOT NULL DEFAULT FALSE,
    is_sent BOOLEAN NOT NULL DEFAULT FALSE,

    -- Push notification support
    push_token VARCHAR(500),

    -- Deep link for mobile navigation
    deep_link VARCHAR(500),

    -- Notification priority
    priority VARCHAR(20) NOT NULL DEFAULT 'NORMAL',

    -- Scheduling
    scheduled_at TIMESTAMP NULL,
    sent_at TIMESTAMP NULL,
    read_at TIMESTAMP NULL,

    -- Retry system
    retry_count INT NOT NULL DEFAULT 0,
    last_retry_at TIMESTAMP NULL,

    -- Error handling
    error_message VARCHAR(500),

    -- Audit fields
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    -- Soft delete
    deleted_at TIMESTAMP NULL,

    -- Soft delete safe unique support
    deleted_id BIGINT NOT NULL DEFAULT 0,

    -- =========================================================================
    -- FOREIGN KEYS
    -- =========================================================================

    CONSTRAINT fk_notif_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_notif_trans
        FOREIGN KEY (related_transaction_id)
        REFERENCES transactions(id)
        ON DELETE SET NULL,

    CONSTRAINT fk_notif_category
        FOREIGN KEY (related_category_id)
        REFERENCES categories(id)
        ON DELETE SET NULL,

    -- =========================================================================
    -- CHECK CONSTRAINTS
    -- =========================================================================

    CONSTRAINT chk_notif_type
        CHECK (
            type IN (
                'BUDGET_ALERT',
                'REMINDER',
                'INFO',
                'SYSTEM',
                'SECURITY',
                'SYNC',
                'WARNING'
            )
        ),

    CONSTRAINT chk_notif_priority
        CHECK (
            priority IN (
                'LOW',
                'NORMAL',
                'HIGH',
                'URGENT'
            )
        ),

    CONSTRAINT chk_retry_count
        CHECK (retry_count >= 0),

    CONSTRAINT chk_read_time
        CHECK (
            read_at IS NULL
            OR read_at >= created_at
        ),

    CONSTRAINT chk_sent_time
        CHECK (
            sent_at IS NULL
            OR sent_at >= created_at
        ),

    -- =========================================================================
    -- INDEXES
    -- =========================================================================

    -- Main mobile notification list
    INDEX idx_notif_user_created (
        user_id,
        deleted_at,
        created_at DESC
    ),

    -- Unread notifications
    INDEX idx_notif_user_read (
        user_id,
        is_read,
        deleted_at,
        created_at DESC
    ),

    -- Push notification queue
    INDEX idx_notif_send_queue (
        is_sent,
        scheduled_at,
        deleted_at
    ),

    -- Notification retry queue
    INDEX idx_notif_retry (
        retry_count,
        last_retry_at
    ),

    -- Notification type filtering
    INDEX idx_notif_type (
        type
    ),

    -- Priority filtering
    INDEX idx_notif_priority (
        priority
    ),

    -- Related transaction lookup
    INDEX idx_notif_transaction (
        related_transaction_id
    ),

    -- Related category lookup
    INDEX idx_notif_category (
        related_category_id
    ),

    -- Fast cleanup query
    INDEX idx_notif_deleted (
        deleted_at
    ),

    -- Fulltext search
    FULLTEXT INDEX ft_notif_content (
        title,
        message
    )

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;

-- ============================================================================

-- TABLE: audit_logs

-- Description: Audit trail for sensitive operations

-- ============================================================================
-- ============================================================================
-- TABLE: audit_logs
-- Description:
-- Audit trail for security, tracking, compliance, debugging
-- Optimized for:
-- - Spring Boot + JPA
-- - High write performance
-- - Analytics
-- - Security monitoring
-- - Offline-first mobile sync debugging
-- ============================================================================

CREATE TABLE audit_logs (

    id BIGINT PRIMARY KEY AUTO_INCREMENT,

    -- UUID for distributed systems / microservices
    sync_id BINARY(16) NOT NULL UNIQUE,

    -- User who performed the action
    user_id BIGINT NULL,

    -- Entity information
    entity_type VARCHAR(100) NOT NULL,
    entity_id BIGINT NOT NULL,

    -- Action type
    action VARCHAR(50) NOT NULL,

    -- Optional business event
    event_type VARCHAR(100),

    -- Old/New data snapshots
    old_values JSON,
    new_values JSON,

    -- Human readable description
    changes_description TEXT,

    -- Security / device tracking
    ip_address VARCHAR(45),
    user_agent VARCHAR(500),

    -- Mobile / API tracking
    device_id VARCHAR(255),
    device_type VARCHAR(50),

    -- API request tracing
    request_id VARCHAR(255),
    session_id VARCHAR(255),

    -- Endpoint info
    endpoint VARCHAR(500),
    http_method VARCHAR(10),

    -- Result status
    status VARCHAR(20) NOT NULL DEFAULT 'SUCCESS',

    -- Error tracking
    error_message TEXT,

    -- Execution time
    execution_time_ms INT,

    -- Audit timestamp
    created_at TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    -- =========================================================================
    -- FOREIGN KEYS
    -- =========================================================================

    CONSTRAINT fk_audit_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE SET NULL,

    -- =========================================================================
    -- CHECK CONSTRAINTS
    -- =========================================================================

    CONSTRAINT chk_audit_action
        CHECK (
            action IN (
                'CREATE',
                'UPDATE',
                'DELETE',
                'LOGIN',
                'LOGOUT',
                'REGISTER',
                'VERIFY_EMAIL',
                'RESET_PASSWORD',
                'UPLOAD',
                'DOWNLOAD',
                'SYNC',
                'EXPORT',
                'IMPORT'
            )
        ),

    CONSTRAINT chk_audit_status
        CHECK (
            status IN (
                'SUCCESS',
                'FAILED',
                'WARNING'
            )
        ),

    CONSTRAINT chk_execution_time
        CHECK (
            execution_time_ms IS NULL
            OR execution_time_ms >= 0
        ),

    CONSTRAINT chk_http_method
        CHECK (
            http_method IS NULL
            OR http_method IN (
                'GET',
                'POST',
                'PUT',
                'PATCH',
                'DELETE'
            )
        ),

    -- =========================================================================
    -- INDEXES
    -- =========================================================================

    -- User activity history
    INDEX idx_audit_user_created (
        user_id,
        created_at DESC
    ),

    -- Entity tracking
    INDEX idx_audit_entity (
        entity_type,
        entity_id,
        created_at DESC
    ),

    -- Action analytics
    INDEX idx_audit_action (
        action,
        created_at DESC
    ),

    -- Status monitoring
    INDEX idx_audit_status (
        status,
        created_at DESC
    ),

    -- API tracing
    INDEX idx_audit_request (
        request_id
    ),

    -- Session tracking
    INDEX idx_audit_session (
        session_id
    ),

    -- Endpoint analytics
    INDEX idx_audit_endpoint (
        endpoint(255)
    ),

    -- Event type analytics
    INDEX idx_audit_event (
        event_type
    ),

    -- Security monitoring
    INDEX idx_audit_ip (
        ip_address
    ),

    -- Fast chronological sorting
    INDEX idx_audit_created (
        created_at DESC
    ),

    -- Fulltext search
    FULLTEXT INDEX ft_audit_description (
        changes_description,
        error_message
    )

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;



-- ============================================================================
-- INDEXES FOR PERFORMANCE OPTIMIZATION (Đã sửa tên cột & Xóa các index trùng)
-- ============================================================================

-- Composite indexes for common query patterns
CREATE INDEX idx_trans_user_date_delete ON transactions(user_id, transaction_datetime DESC, deleted_at);
CREATE INDEX idx_trans_user_type_date ON transactions(user_id, type, transaction_datetime DESC);
CREATE INDEX idx_trans_user_cat_date ON transactions(user_id, category_id, transaction_datetime DESC);
CREATE INDEX idx_trans_user_pm_date ON transactions(user_id, payment_method_id, transaction_datetime DESC);

-- Indexes for date range queries
CREATE INDEX idx_trans_date_range ON transactions(transaction_datetime DESC);

-- ============================================================================
-- VIEWS FOR MOBILE API OPTIMIZATION (Đã sửa tên cột)
-- ============================================================================

-- View for transaction list with category and payment method details
CREATE VIEW v_transactions_summary AS
SELECT
    t.id,
    t.user_id,
    t.amount,
    t.type,
    t.transaction_datetime, -- Đã sửa
    t.description,
    t.status,
    c.id as category_id,
    c.name as category_name,
    c.icon as category_icon,
    c.color as category_color,
    pm.id as payment_method_id,
    pm.name as payment_method_name,
    COUNT(ta.id) as attachment_count,
    t.created_at,
    t.updated_at
FROM transactions t
LEFT JOIN categories c ON t.category_id = c.id
LEFT JOIN payment_methods pm ON t.payment_method_id = pm.id
LEFT JOIN transaction_attachments ta ON t.id = ta.transaction_id AND ta.deleted_at IS NULL
WHERE t.deleted_at IS NULL
GROUP BY
    t.id, t.user_id, t.amount, t.type, t.transaction_datetime, t.description,
    t.status, c.id, c.name, c.icon, c.color, pm.id, pm.name, t.created_at, t.updated_at;

-- View for monthly summary per user
CREATE VIEW v_monthly_summary AS
SELECT
    t.user_id,
    YEAR(t.transaction_datetime) as year,   -- Đã sửa
    MONTH(t.transaction_datetime) as month, -- Đã sửa
    t.type,
    c.id as category_id,
    c.name as category_name,
    COUNT(t.id) as transaction_count,
    SUM(t.amount) as total_amount,
    MIN(t.amount) as min_amount,
    MAX(t.amount) as max_amount,
    AVG(t.amount) as avg_amount
FROM transactions t
LEFT JOIN categories c ON t.category_id = c.id
WHERE t.deleted_at IS NULL
GROUP BY t.user_id, year, month, t.type, c.id, c.name;

-- ============================================================================
-- STORED PROCEDURES FOR COMMON OPERATIONS (Đã sửa tên cột)
-- ============================================================================

DELIMITER //

CREATE PROCEDURE sp_get_transaction_summary(
    IN p_user_id BIGINT,
    IN p_start_date DATETIME, -- Đã sửa kiểu dữ liệu để khớp với DATETIME
    IN p_end_date DATETIME    -- Đã sửa kiểu dữ liệu để khớp với DATETIME
)
BEGIN
    SELECT
        t.type,
        c.name as category_name,
        COUNT(*) as transaction_count,
        SUM(t.amount) as total_amount
    FROM transactions t
    LEFT JOIN categories c ON t.category_id = c.id
    WHERE t.user_id = p_user_id
        AND t.transaction_datetime BETWEEN p_start_date AND p_end_date -- Đã sửa
        AND t.deleted_at IS NULL
    GROUP BY t.type, c.name
    ORDER BY t.type, total_amount DESC;
END//

DELIMITER ;