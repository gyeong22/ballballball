CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE IF NOT EXISTS companion_content_embedding (
    companion_content_embedding_id BIGSERIAL PRIMARY KEY,
    companion_id BIGINT NOT NULL UNIQUE,
    embedding VECTOR(1536),
    embedding_model VARCHAR(50),
    content_hash VARCHAR(64),
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS user_embedding (
    user_id BIGINT PRIMARY KEY,
    embedding VECTOR(1536),
    embedding_model VARCHAR(50),
    user_hash VARCHAR(64),
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS companion_profile_embedding (
   companion_profile_embedding_id BIGSERIAL PRIMARY KEY,
   companion_id BIGINT NOT NULL UNIQUE,
   companion_avg_embedding VECTOR(1536),
    embedding_model VARCHAR(50),
    companion_avg_embedding_count INT NOT NULL DEFAULT 0,
    recipe_version VARCHAR(50),
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now()
    );

