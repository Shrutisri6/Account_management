

CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,

    date_of_birth DATE,

    user_type VARCHAR(20) NOT NULL
        CHECK (user_type IN (
            'STUDENT',
            'GUARDIAN',
            'TEACHER',
            'ADMIN'
        )),

    user_status VARCHAR(20) NOT NULL DEFAULT 'PENDING'
        CHECK (user_status IN (
            'PENDING',
            'ACTIVE',
            'SUSPENDED',
            'INACTIVE'
        )),

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);



CREATE TABLE IF NOT EXISTS profiles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL UNIQUE,

    profile_name VARCHAR(100) NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_profiles_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
);



CREATE INDEX IF NOT EXISTS idx_users_user_type
    ON users(user_type);

CREATE INDEX IF NOT EXISTS idx_users_user_status
    ON users(user_status);
