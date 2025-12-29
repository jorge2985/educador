-- Usuarios y autenticación
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    username VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(255),
    avatar_url TEXT,
    role VARCHAR(20) DEFAULT 'free_user' CHECK (role IN ('free_user', 'premium_user', 'admin')),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

-- Perfil de aprendizaje del usuario
CREATE TABLE user_learning_profiles (
    user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    current_level INTEGER DEFAULT 1,
    total_xp INTEGER DEFAULT 0,
    streak_days INTEGER DEFAULT 0,
    last_activity_date DATE,
    learning_style VARCHAR(50),
    difficulty_preference VARCHAR(20) DEFAULT 'adaptive'
);

-- Áreas de aprendizaje
CREATE TABLE learning_areas (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    icon_name VARCHAR(50),
    color_hex VARCHAR(7),
    sort_order INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Niveles (10 por área)
CREATE TABLE levels (
    id SERIAL PRIMARY KEY,
    area_id INTEGER REFERENCES learning_areas(id) ON DELETE CASCADE,
    level_number INTEGER NOT NULL CHECK (level_number BETWEEN 1 AND 10),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    required_xp INTEGER NOT NULL,
    difficulty VARCHAR(50),
    academic_equivalent VARCHAR(100),
    sort_order INTEGER,
    UNIQUE(area_id, level_number)
);

-- Etapas (10 por nivel)
CREATE TABLE stages (
    id SERIAL PRIMARY KEY,
    level_id INTEGER REFERENCES levels(id) ON DELETE CASCADE,
    stage_number INTEGER NOT NULL CHECK (stage_number BETWEEN 1 AND 10),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    estimated_duration_minutes INTEGER,
    unlock_conditions JSONB,
    sort_order INTEGER,
    UNIQUE(level_id, stage_number)
);

-- Unidades teórico-prácticas (10 por etapa)
CREATE TABLE units (
    id SERIAL PRIMARY KEY,
    stage_id INTEGER REFERENCES stages(id) ON DELETE CASCADE,
    unit_number INTEGER NOT NULL CHECK (unit_number BETWEEN 1 AND 10),
    title VARCHAR(200) NOT NULL,
    theory_content TEXT,
    practical_exercises JSONB,
    learning_objectives TEXT[],
    difficulty_score DECIMAL(3,2) DEFAULT 1.0,
    ai_generated BOOLEAN DEFAULT FALSE,
    ai_generation_parameters JSONB,
    version INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Evaluaciones finales (1 por etapa)
CREATE TABLE evaluations (
    id SERIAL PRIMARY KEY,
    stage_id INTEGER REFERENCES stages(id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    questions JSONB NOT NULL, -- Array de preguntas con opciones
    passing_score INTEGER DEFAULT 70,
    time_limit_minutes INTEGER DEFAULT 30,
    max_attempts_free INTEGER DEFAULT 5,
    max_attempts_premium INTEGER DEFAULT NULL, -- NULL = ilimitado
    is_cumulative BOOLEAN DEFAULT TRUE
);

-- Progreso del usuario
CREATE TABLE user_progress (
    id SERIAL PRIMARY KEY,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    unit_id INTEGER REFERENCES units(id) ON DELETE CASCADE,
    stage_id INTEGER REFERENCES stages(id) ON DELETE CASCADE,
    level_id INTEGER REFERENCES levels(id) ON DELETE CASCADE,
    area_id INTEGER REFERENCES learning_areas(id) ON DELETE CASCADE,
    status VARCHAR(20) DEFAULT 'locked' CHECK (status IN ('locked', 'unlocked', 'in_progress', 'completed')),
    completion_percentage INTEGER DEFAULT 0,
    started_at TIMESTAMP,
    completed_at TIMESTAMP,
    score DECIMAL(5,2),
    time_spent_minutes INTEGER DEFAULT 0,
    UNIQUE(user_id, unit_id)
);

-- Intentos de evaluación
CREATE TABLE evaluation_attempts (
    id SERIAL PRIMARY KEY,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    evaluation_id INTEGER REFERENCES evaluations(id) ON DELETE CASCADE,
    attempt_number INTEGER NOT NULL,
    score INTEGER,
    passed BOOLEAN,
    answers JSONB,
    started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP,
    time_spent_seconds INTEGER
);

-- Límites de usuario free
CREATE TABLE user_limits (
    user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    evaluation_attempts_today INTEGER DEFAULT 0,
    last_attempt_reset DATE DEFAULT CURRENT_DATE,
    locked_until TIMESTAMP,
    lock_reason VARCHAR(100)
);

-- Suscripciones y pagos
CREATE TABLE subscriptions (
    id SERIAL PRIMARY KEY,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    provider VARCHAR(50) CHECK (provider IN ('stripe', 'mercadopago', 'apple', 'google')),
    provider_subscription_id VARCHAR(255),
    plan_type VARCHAR(50),
    status VARCHAR(50) DEFAULT 'active',
    current_period_start TIMESTAMP,
    current_period_end TIMESTAMP,
    cancel_at_period_end BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Generación de contenido por IA
CREATE TABLE ai_generated_content (
    id SERIAL PRIMARY KEY,
    unit_id INTEGER REFERENCES units(id) ON DELETE CASCADE,
    prompt TEXT NOT NULL,
    model_used VARCHAR(50),
    parameters JSONB,
    generated_content TEXT,
    quality_score DECIMAL(3,2),
    reviewed_by_admin BOOLEAN DEFAULT FALSE,
    admin_notes TEXT,
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Logs de actividad
CREATE TABLE activity_logs (
    id SERIAL PRIMARY KEY,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(50),
    entity_id INTEGER,
    details JSONB,
    ip_address INET,
    user_agent TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);