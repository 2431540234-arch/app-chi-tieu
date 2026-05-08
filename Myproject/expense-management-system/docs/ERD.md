# Entity Relationship Diagram (ERD) - Text Format

## ERD ASCII Visualization

```
┌────────────────────────────────────────────────────────────────────────────┐
│                          EXPENSE MANAGEMENT SYSTEM ERD                      │
└────────────────────────────────────────────────────────────────────────────┘

                                    ┌─────────────┐
                                    │   users     │
                                    ├─────────────┤
                                    │ id (PK)     │
                                    │ email (UQ)  │
                                    │ password    │
                                    │ first_name  │
                                    │ last_name   │
                                    │ phone       │
                                    │ is_active   │
                                    │ is_verified │
                                    │ created_at  │
                                    │ updated_at  │
                                    │ deleted_at  │◄──┐
                                    │ created_by  │   │
                                    │ updated_by  │   │
                                    └──────┬──────┘   │
                                           │         │
                    ┌──────────────────────┼──────────┼──────────────────────┐
                    │                      │          │                      │
                    ▼ (1:1)                │          │                      ▼ (1:N)
            ┌──────────────────┐           │          │           ┌──────────────────────┐
            │ user_preferences │           │          │           │   transactions       │
            ├──────────────────┤           │          │           ├──────────────────────┤
            │ id (PK)          │           │          │           │ id (PK)              │
            │ user_id (FK)     │◄──────────┴──────────┴───────────┤ user_id (FK)         │
            │ currency         │                      │           │ category_id (FK)     │
            │ language         │                      │           │ payment_method_id(FK)│
            │ date_format      │                      │           │ amount               │
            │ timezone         │                      │           │ transaction_date     │
            │ notification...  │                      │           │ description          │
            │ theme            │                      │           │ status               │
            │ created_at       │                      │           │ notes                │
            │ updated_at       │                      │           │ created_at           │
            │ deleted_at       │                      │           │ updated_at           │
            └──────────────────┘                      │           │ deleted_at           │
                                                      │           │ created_by           │
                                                      │           │ updated_by           │
                                    ┌─────────────────┼───────────┤ recurring_trans_id(FK)
                                    │                 │           └──────────────────────┘
                    ┌───────────────┤                 │                      ▲ (1:N)
                    │ (1:N)         │                 │                      │
                    │               ▼                 │                      │
            ┌──────────────────┐ ┌─────────────────────┬──┐        ┌──────────────────────┐
            │    categories    │ │ payment_methods     │  │        │transaction_attachm. │
            ├──────────────────┤ ├─────────────────────┤  │        ├──────────────────────┤
            │ id (PK)          │ │ id (PK)             │  │        │ id (PK)              │
            │ user_id (FK)     │◄┤ user_id (FK)        │  │        │ transaction_id(FK)   │
            │ name             │ │ name                │  │        │ file_url             │
            │ type (expense/..│ │ type                │  │        │ file_name            │
            │ icon            │ │ is_default          │  │        │ description          │
            │ color           │ │ is_active           │  │        │ created_at           │
            │ created_at      │ │ created_at          │  │        │ updated_at           │
            │ updated_at      │ │ updated_at          │  │        │ deleted_at           │
            │ deleted_at      │ │ deleted_at          │  │        └──────────────────────┘
            │ created_by      │ │ created_by          │  │
            │ updated_by      │ │ updated_by          │  │
            └──────┬───────────┘ └─────────────────────┴──┘
                   │ (1:N)                │ (1:N)
                   ▼                      ▼
            ┌───────────────┐     ┌──────────────────────┐
            │ budget_categ. │     │   recurring_trans.   │
            ├───────────────┤     ├──────────────────────┤
            │ id (PK)       │     │ id (PK)              │
            │ user_id(FK)   │     │ user_id (FK)         │
            │ category_id   │     │ category_id (FK)     │
            │ (FK)          │     │ payment_method_id(FK)│
            │ amount        │     │ name                 │
            │ period        │     │ amount               │
            │ year          │     │ frequency            │
            │ month         │     │ next_occurrence_date │
            │ alert_percent │     │ last_executed_date   │
            │ created_at    │     │ end_date             │
            │ updated_at    │     │ is_active            │
            │ deleted_at    │     │ notes                │
            │ created_by    │     │ created_at           │
            │ updated_by    │     │ updated_at           │
            └───────────────┘     │ deleted_at           │
                                  │ created_by           │
                                  │ updated_by           │
                                  └──────────────────────┘
                                           │ (1:N)
                                           ▼
                        ┌──────────────────────────────┐
                        │     notifications            │
                        ├──────────────────────────────┤
                        │ id (PK)                      │
                        │ user_id (FK)                 │
                        │ type (alert/reminder/info)   │
                        │ title                        │
                        │ message                      │
                        │ related_transaction_id(FK)   │
                        │ is_read                      │
                        │ is_sent                      │
                        │ scheduled_at                 │
                        │ sent_at                      │
                        │ created_at                   │
                        │ updated_at                   │
                        └──────────────────────────────┘


                        ┌──────────────────────────────┐
                        │      audit_logs              │
                        ├──────────────────────────────┤
                        │ id (PK)                      │
                        │ user_id (FK)                 │
                        │ entity_type                  │
                        │ entity_id                    │
                        │ action                       │
                        │ old_values (JSON)            │
                        │ new_values (JSON)            │
                        │ changes_description          │
                        │ ip_address                   │
                        │ user_agent                   │
                        │ created_at                   │
                        └──────────────────────────────┘
```

## Relationship Legend

| Symbol | Meaning |
|--------|---------|
| 1:1 | One-to-One relationship |
| 1:N | One-to-Many relationship |
| N:1 | Many-to-One relationship |
| (PK) | Primary Key |
| (FK) | Foreign Key |
| (UQ) | Unique constraint |
| ◄── | Points to parent entity |
| ─► | Relationship direction |

## Relationship Summary Table

| From Entity | To Entity | Relationship | Cardinality | Cascade | Fetch |
|-------------|-----------|--------------|-------------|---------|-------|
| users | user_preferences | One-to-One | 1:1 | DELETE | LAZY |
| users | transactions | One-to-Many | 1:N | CASCADE | LAZY |
| users | categories | One-to-Many | 1:N | CASCADE | LAZY |
| users | payment_methods | One-to-Many | 1:N | CASCADE | LAZY |
| users | budget_categories | One-to-Many | 1:N | CASCADE | LAZY |
| users | recurring_transactions | One-to-Many | 1:N | CASCADE | LAZY |
| users | notifications | One-to-Many | 1:N | CASCADE | LAZY |
| users | audit_logs | One-to-Many | 1:N | NONE | LAZY |
| categories | transactions | One-to-Many | 1:N | SET NULL | EAGER |
| categories | budget_categories | One-to-Many | 1:N | CASCADE | LAZY |
| payment_methods | transactions | One-to-Many | 1:N | SET NULL | EAGER |
| transactions | transaction_attachments | One-to-Many | 1:N | CASCADE | LAZY |
| recurring_transactions | transactions | One-to-Many | 1:N | DELETE | LAZY |

## Key Design Decisions

### 1. Soft Delete Support
- All main entities include `deleted_at` column
- Queries filter `deleted_at IS NULL`
- Enables data retention and compliance
- Supports audit trail preservation

### 2. Audit Trail
- All main entities track: `created_at`, `updated_at`, `created_by`, `updated_by`
- Separate `audit_logs` table for sensitive operations
- Enables user action tracking and compliance reporting

### 3. User Isolation
- Every transaction/category/preference tied to specific user
- All queries include `user_id` filter
- Prevents cross-user data leakage
- Enables multi-tenant architecture

### 4. Cascading Deletes
- User deletion cascades to all user-owned entities
- Recurring transaction deletion cascades to linked transactions
- Ensures referential integrity
- Prevents orphaned records

### 5. Lazy Loading Strategy
- Transaction attachments loaded on-demand
- User preferences loaded separately
- Recurring transactions loaded only when needed
- Reduces initial payload for list views

### 6. Eager Loading Strategy
- Categories eagerly loaded (needed for dropdowns)
- Payment methods eagerly loaded (needed for transaction creation)
- Minimal performance impact due to small data volumes

---


