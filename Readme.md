# ERD auth flow

```mermaid

erDiagram
USERS ||--|| EMAIL_VERIFICATIONS : verifies 
USERS ||--o{ USER_SESSIONS : owns
USERS ||--o{ PASSWORD_RESETS : request
USERS {
    INT id PK 
    STRING full_name
    STRING user_name
    INT age
    STRING email
    VARCHAR(255) password
    TIMESTAMP created_at
    TIMESTAMP updated_at
}

EMAIL_VERIFICATIONS {
    INT id PK
    INT user_id FK
    VARCHAR token
    TIMESTAMP expired_at
    TIMESTAMP verified_at
}

USER_SESSIONS{
    INT id pk
    INT user_id FK
    VARCHAR session_token
    TIMESTAMP expired_at
    TIMESTAMP created_at
}

PASSWORD_RESETS {
    INT id pk
    INT user_id fk
    VARCHAR token
    TIMESTAMP expired_at
    TIMESTAMP created_at
}

```