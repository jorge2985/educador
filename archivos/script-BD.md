database/
├── migrations/
│   ├── 001_initial_schema.up.sql
│   ├── 001_initial_schema.down.sql
│   ├── 002_add_user_limits.up.sql
│   ├── 002_add_user_limits.down.sql
│   ├── 003_add_ai_content_tracking.up.sql
│   ├── 003_add_ai_content_tracking.down.sql
│   ├── 004_add_payment_tables.up.sql
│   └── ...
├── seeds/
│   ├── 01_learning_areas.sql
│   ├── 02_levels_structure.sql
│   ├── 03_sample_content.sql
│   └── 04_admin_users.sql
├── functions/
│   ├── calculate_user_progress.sql
│   ├── check_unlock_conditions.sql
│   ├── reset_daily_limits.sql
│   └── ...
├── triggers/
│   ├── update_progress_on_completion.sql
│   ├── enforce_attempt_limits.sql
│   ├── log_content_generation.sql
│   └── ...
└── views/
    ├── user_progress_summary.sql
    ├── active_subscriptions.sql
    ├── content_quality_metrics.sql
    └── ...