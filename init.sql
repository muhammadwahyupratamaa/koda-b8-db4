CREATE TABLE "users" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "full_name" VARCHAR(100) NOT NULL,
    "user_name" VARCHAR(100) NOT NULL UNIQUE,
    "age" INT NOT NULL,
    "email" VARCHAR(100) NOT NULL UNIQUE,
    "password" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP DEFAULT NOW(),
    "updated_at" TIMESTAMP DEFAULT NOW()
);

CREATE TABLE "email_verification"(
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "user_id" INT NOT NULL UNIQUE,
    "token" VARCHAR(255) NOT NULL UNIQUE,
    "expired_at" TIMESTAMP DEFAULT NOW(),
    "verified_at" TIMESTAMP DEFAULT NOW(),

    CONSTRAINT "fk_email_verification_user"
            FOREIGN KEY("user_id")
            REFERENCES "users"("id")

);

CREATE TABLE "user_sessions"(
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "user_id" INT NOT NULL UNIQUE,
    "session_token" INT NOT NULL UNIQUE,
    "expired_at" TIMESTAMP DEFAULT NOW(),
    "created_at" TIMESTAMP DEFAULT NOW(),

    CONSTRAINT "fk_user_sessions_user"
            FOREIGN KEY("user_id")
            REFERENCES "users"("id")
);

CREATE TABLE "password_resets"(
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "user_id" INT NOT NULL UNIQUE,
    "token" VARCHAR(255) NOT NULL UNIQUE,
    "expired_at" TIMESTAMP DEFAULT NOW(),
    "created_at" TIMESTAMP DEFAULT NOW(),

    CONSTRAINT "fk_password_resets_user"
            FOREIGN KEY("user_id")
            REFERENCES "users"("id")
);

