USE expense_db;

-- ============================================================================
-- Sample Users
-- ============================================================================
INSERT INTO users (sync_id, email, password_hash, first_name, last_name, phone, is_active, is_verified) VALUES
(UUID_TO_BIN(UUID()), 'john.doe@example.com', '$2a$10$dXJ3SW6G7P50eS3BQixgZ.7iq.dH.5EV8XaKL8sHvHNGc/s.bZXwy', 'John', 'Doe', '+1-555-0001', TRUE, TRUE),
(UUID_TO_BIN(UUID()), 'jane.smith@example.com', '$2a$10$dXJ3SW6G7P50eS3BQixgZ.7iq.dH.5EV8XaKL8sHvHNGc/s.bZXwy', 'Jane', 'Smith', '+1-555-0002', TRUE, TRUE),
(UUID_TO_BIN(UUID()), 'bob.wilson@example.com', '$2a$10$dXJ3SW6G7P50eS3BQixgZ.7iq.dH.5EV8XaKL8sHvHNGc/s.bZXwy', 'Bob', 'Wilson', '+1-555-0003', TRUE, TRUE);

-- ============================================================================
-- Sample User Preferences
-- ============================================================================
INSERT INTO user_preferences (sync_id, user_id, currency, language, timezone, budget_alert_percentage) VALUES
(UUID_TO_BIN(UUID()), 1, 'USD', 'en', 'America/New_York', 80),
(UUID_TO_BIN(UUID()), 2, 'USD', 'en', 'America/Los_Angeles', 75),
(UUID_TO_BIN(UUID()), 3, 'EUR', 'en', 'Europe/London', 85);

-- ============================================================================
-- Sample Expense Categories
-- ============================================================================
INSERT INTO categories (sync_id, user_id, name, type, icon, color, is_default, created_by) VALUES
-- John's categories
(UUID_TO_BIN(UUID()), 1, 'Food & Dining', 'EXPENSE', '🍽️', '#FF6B6B', TRUE, 1),
(UUID_TO_BIN(UUID()), 1, 'Transportation', 'EXPENSE', '🚗', '#4ECDC4', TRUE, 1),
(UUID_TO_BIN(UUID()), 1, 'Entertainment', 'EXPENSE', '🎬', '#45B7D1', TRUE, 1),
(UUID_TO_BIN(UUID()), 1, 'Shopping', 'EXPENSE', '🛍️', '#FFA07A', TRUE, 1),
(UUID_TO_BIN(UUID()), 1, 'Utilities', 'EXPENSE', '⚡', '#95E1D3', TRUE, 1),
(UUID_TO_BIN(UUID()), 1, 'Healthcare', 'EXPENSE', '⚕️', '#F38181', TRUE, 1),
(UUID_TO_BIN(UUID()), 1, 'Education', 'EXPENSE', '📚', '#AA96DA', TRUE, 1),
(UUID_TO_BIN(UUID()), 1, 'Savings', 'INCOME', '💰', '#FCBAD3', TRUE, 1),
(UUID_TO_BIN(UUID()), 1, 'Salary', 'INCOME', '💼', '#A8D8EA', TRUE, 1),
-- Jane's categories
(UUID_TO_BIN(UUID()), 2, 'Groceries', 'EXPENSE', '🛒', '#FF6B6B', TRUE, 2),
(UUID_TO_BIN(UUID()), 2, 'Rent', 'EXPENSE', '🏠', '#4ECDC4', TRUE, 2),
(UUID_TO_BIN(UUID()), 2, 'Freelance Income', 'INCOME', '💻', '#A8D8EA', TRUE, 2),
-- Bob's categories
(UUID_TO_BIN(UUID()), 3, 'Meals', 'EXPENSE', '🍕', '#FF6B6B', TRUE, 3),
(UUID_TO_BIN(UUID()), 3, 'Gas', 'EXPENSE', '⛽', '#4ECDC4', TRUE, 3),
(UUID_TO_BIN(UUID()), 3, 'Bonus', 'INCOME', '🎁', '#FCBAD3', TRUE, 3);

-- ============================================================================
-- Sample Payment Methods
-- ============================================================================
INSERT INTO payment_methods (sync_id, user_id, name, type, account_last_digits, is_default, is_active, created_by) VALUES
(UUID_TO_BIN(UUID()), 1, 'Chase Debit Card', 'DEBIT_CARD', '1234', TRUE, TRUE, 1),
(UUID_TO_BIN(UUID()), 1, 'Amex Credit Card', 'CREDIT_CARD', '5678', FALSE, TRUE, 1),
(UUID_TO_BIN(UUID()), 1, 'Cash Wallet', 'CASH', NULL, FALSE, TRUE, 1),
(UUID_TO_BIN(UUID()), 2, 'Bank of America', 'BANK_TRANSFER', '9876', TRUE, TRUE, 2),
(UUID_TO_BIN(UUID()), 2, 'Personal Cash', 'CASH', NULL, FALSE, TRUE, 2),
(UUID_TO_BIN(UUID()), 3, 'Wells Fargo Card', 'DEBIT_CARD', '4321', TRUE, TRUE, 3),
(UUID_TO_BIN(UUID()), 3, 'PayPal Wallet', 'WALLET', '1111', FALSE, TRUE, 3);

-- ============================================================================
-- Sample Recurring Transactions
-- ============================================================================
INSERT INTO recurring_transactions
(sync_id, user_id, category_id, payment_method_id, name, type, amount, frequency, start_date, next_occurrence_datetime, end_date, is_active, created_by)
VALUES
(UUID_TO_BIN(UUID()), 1, 5, 1, 'Monthly Electricity Bill', 'EXPENSE', 120.00, 'MONTHLY', '2025-01-01', DATE_ADD(CURDATE(), INTERVAL 1 MONTH), NULL, TRUE, 1),
(UUID_TO_BIN(UUID()), 1, 2, 1, 'Weekly Gas fillup', 'EXPENSE', 50.00, 'WEEKLY', '2025-01-06', DATE_ADD(CURDATE(), INTERVAL 1 WEEK), NULL, TRUE, 1),
(UUID_TO_BIN(UUID()), 1, 9, 1, 'Monthly Salary', 'INCOME', 4500.00, 'MONTHLY', '2025-01-01', DATE_ADD(CURDATE(), INTERVAL 1 MONTH), NULL, TRUE, 1),
(UUID_TO_BIN(UUID()), 2, 10, 4, 'Weekly Groceries', 'EXPENSE', 80.00, 'WEEKLY', '2025-01-06', DATE_ADD(CURDATE(), INTERVAL 1 WEEK), NULL, TRUE, 2),
(UUID_TO_BIN(UUID()), 2, 11, 4, 'Monthly Rent', 'EXPENSE', 1200.00, 'MONTHLY', '2025-01-01', DATE_ADD(CURDATE(), INTERVAL 1 MONTH), NULL, TRUE, 2);

-- ============================================================================
-- Sample Transactions
-- ============================================================================
INSERT INTO transactions
(sync_id, user_id, category_id, payment_method_id, amount, type, transaction_datetime, description, status, created_by)
VALUES

-- =========================================================================
-- JOHN TRANSACTIONS
-- =========================================================================

-- Food & Dining (category_id = 1)
(UUID_TO_BIN(UUID()), 1, 1, 1, 45.50, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 25 DAY), 'Lunch at downtown cafe', 'CONFIRMED', 1),
(UUID_TO_BIN(UUID()), 1, 1, 1, 32.75, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 22 DAY), 'Dinner restaurant', 'CONFIRMED', 1),
(UUID_TO_BIN(UUID()), 1, 1, 1, 28.00, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 18 DAY), 'Coffee and snacks', 'CONFIRMED', 1),
(UUID_TO_BIN(UUID()), 1, 1, 1, 55.20, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 15 DAY), 'Italian restaurant', 'CONFIRMED', 1),

-- Transportation (category_id = 2)
(UUID_TO_BIN(UUID()), 1, 2, 1, 50.00, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 20 DAY), 'Gas fillup', 'CONFIRMED', 1),
(UUID_TO_BIN(UUID()), 1, 2, 1, 15.00, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 10 DAY), 'Uber ride', 'CONFIRMED', 1),

-- Entertainment (category_id = 3)
(UUID_TO_BIN(UUID()), 1, 3, 2, 12.99, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 8 DAY), 'Movie ticket', 'CONFIRMED', 1),
(UUID_TO_BIN(UUID()), 1, 3, 1, 25.00, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 3 DAY), 'Concert ticket', 'CONFIRMED', 1),

-- Shopping (category_id = 4)
(UUID_TO_BIN(UUID()), 1, 4, 2, 89.99, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 12 DAY), 'Clothing store', 'CONFIRMED', 1),
(UUID_TO_BIN(UUID()), 1, 4, 2, 45.50, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 5 DAY), 'Books and supplies', 'CONFIRMED', 1),

-- Salary income (category_id = 9)
(UUID_TO_BIN(UUID()), 1, 9, 1, 4500.00, 'INCOME', DATE_SUB(NOW(), INTERVAL 27 DAY), 'Monthly salary', 'CONFIRMED', 1),

-- Savings income (category_id = 8)
(UUID_TO_BIN(UUID()), 1, 8, 1, 150.00, 'INCOME', DATE_SUB(NOW(), INTERVAL 2 DAY), 'Freelance project bonus', 'CONFIRMED', 1),

-- =========================================================================
-- JANE TRANSACTIONS
-- =========================================================================

-- Groceries (category_id = 10)
(UUID_TO_BIN(UUID()), 2, 10, 4, 85.45, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 24 DAY), 'Grocery shopping', 'CONFIRMED', 2),
(UUID_TO_BIN(UUID()), 2, 10, 4, 92.30, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 17 DAY), 'Weekly groceries', 'CONFIRMED', 2),
(UUID_TO_BIN(UUID()), 2, 10, 4, 78.99, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 10 DAY), 'Supermarket', 'CONFIRMED', 2),

-- Rent (category_id = 11)
(UUID_TO_BIN(UUID()), 2, 11, 4, 1200.00, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 25 DAY), 'Monthly rent payment', 'CONFIRMED', 2),

-- Freelance Income (category_id = 12)
(UUID_TO_BIN(UUID()), 2, 12, 4, 800.00, 'INCOME', DATE_SUB(NOW(), INTERVAL 20 DAY), 'Freelance writing project', 'CONFIRMED', 2),
(UUID_TO_BIN(UUID()), 2, 12, 4, 500.00, 'INCOME', DATE_SUB(NOW(), INTERVAL 5 DAY), 'Logo design work', 'CONFIRMED', 2),

-- =========================================================================
-- BOB TRANSACTIONS
-- =========================================================================

-- Meals (category_id = 13)
(UUID_TO_BIN(UUID()), 3, 13, 6, 65.00, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 23 DAY), 'Pizza night', 'CONFIRMED', 3),
(UUID_TO_BIN(UUID()), 3, 13, 6, 38.50, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 16 DAY), 'Fast food', 'CONFIRMED', 3),

-- Gas (category_id = 14)
(UUID_TO_BIN(UUID()), 3, 14, 6, 55.00, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 19 DAY), 'Gas fillup', 'CONFIRMED', 3),
(UUID_TO_BIN(UUID()), 3, 14, 6, 60.00, 'EXPENSE', DATE_SUB(NOW(), INTERVAL 8 DAY), 'Gas fillup', 'CONFIRMED', 3),

-- Bonus (category_id = 15)
(UUID_TO_BIN(UUID()), 3, 15, 7, 2000.00, 'INCOME', DATE_SUB(NOW(), INTERVAL 30 DAY), 'Annual bonus', 'CONFIRMED', 3);

-- ============================================================================
-- Sample Budget Categories
-- ============================================================================
INSERT INTO budget_categories
(sync_id, user_id, category_id, amount, period, budget_year, budget_month, alert_percentage, created_by)
VALUES
(UUID_TO_BIN(UUID()), 1, 2, 150.00, 'MONTHLY', 2026, 5, 80, 1),
(UUID_TO_BIN(UUID()), 1, 3, 200.00, 'MONTHLY', 2026, 5, 75, 1),
(UUID_TO_BIN(UUID()), 1, 4, 100.00, 'MONTHLY', 2026, 5, 85, 1),
(UUID_TO_BIN(UUID()), 1, 5, 150.00, 'MONTHLY', 2026, 5, 80, 1),
(UUID_TO_BIN(UUID()), 2, 10, 350.00, 'MONTHLY', 2026, 5, 80, 2),
(UUID_TO_BIN(UUID()), 2, 11, 1200.00, 'MONTHLY', 2026, 5, 100, 2),
(UUID_TO_BIN(UUID()), 3, 13, 200.00, 'MONTHLY', 2026, 5, 80, 3),
(UUID_TO_BIN(UUID()), 3, 14, 250.00, 'MONTHLY', 2026, 5, 75, 3);

-- ============================================================================
-- Sample Notifications
-- ============================================================================
INSERT INTO notifications
(sync_id, user_id, type, title, message, is_read, is_sent, created_at)
VALUES
(UUID_TO_BIN(UUID()), 1, 'BUDGET_ALERT', 'Food Budget Alert', 'You have spent 75% of your Food & Dining budget for May', FALSE, TRUE, DATE_SUB(NOW(), INTERVAL 2 DAY)),
(UUID_TO_BIN(UUID()), 1, 'REMINDER', 'Recurring Transaction Reminder', 'Your weekly gas fillup is due tomorrow', FALSE, TRUE, DATE_SUB(NOW(), INTERVAL 12 HOUR)),
(UUID_TO_BIN(UUID()), 2, 'BUDGET_ALERT', 'Grocery Budget Alert', 'You have spent 90% of your Grocery budget for May', TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 1 DAY)),
(UUID_TO_BIN(UUID()), 3, 'INFO', 'Weekly Summary', 'Your weekly spending summary is ready', FALSE, TRUE, DATE_SUB(NOW(), INTERVAL 6 HOUR));

-- ============================================================================
-- Sample Audit Logs
-- ============================================================================
INSERT INTO audit_logs
(sync_id, user_id, entity_type, entity_id, action, old_values, new_values, changes_description, ip_address, created_at)
VALUES
(UUID_TO_BIN(UUID()), 1, 'users', 1, 'UPDATE', '{"is_verified": false}', '{"is_verified": true}', 'Email verified', '192.168.1.100', DATE_SUB(NOW(), INTERVAL 30 DAY)),
(UUID_TO_BIN(UUID()), 1, 'transactions', 1, 'CREATE', NULL, '{"amount": 45.50, "category": "Food & Dining"}', 'New transaction created', '192.168.1.101', DATE_SUB(NOW(), INTERVAL 25 DAY)),
(UUID_TO_BIN(UUID()), 2, 'categories', 10, 'UPDATE', '{"name": "Grocery"}', '{"name": "Groceries"}', 'Category name updated', '192.168.1.102', DATE_SUB(NOW(), INTERVAL 10 DAY)),
(UUID_TO_BIN(UUID()), 3, 'payment_methods', 7, 'CREATE', NULL, '{"name": "PayPal Wallet", "type": "WALLET"}', 'New payment method added', '192.168.1.103', DATE_SUB(NOW(), INTERVAL 5 DAY));