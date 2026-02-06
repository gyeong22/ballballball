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

INSERT INTO "user" (
    nickname,
    role,
    signup_completed,
    companion_survey_completed,
    companion_temperature,
    created_at,
    updated_at
)
SELECT
    '뽈뽈이',
    'ADMIN',
    true,
    true,
    100,
    now(),
    now()
    WHERE NOT EXISTS (
    SELECT 1
    FROM "user"
    WHERE nickname = '뽈뽈이'
);

-- 밸런스게임 게시판 카테고리
INSERT INTO board (name, description, created_at, updated_at)
SELECT '밸런스게임', '밸런스게임 게시판', now(), now()
WHERE NOT EXISTS (
    SELECT 1 FROM board WHERE name = '밸런스게임'
);

CREATE TABLE IF NOT EXISTS balance_game (
    post_id    BIGINT         PRIMARY KEY REFERENCES post(id),
    question   TEXT            NOT NULL,
    option_a   TEXT            NOT NULL,
    option_b   TEXT            NOT NULL,
    expired_at TIMESTAMPTZ     NULL
);

CREATE TABLE IF NOT EXISTS balance_vote (
    vote_id   BIGSERIAL    PRIMARY KEY,
    post_id   BIGINT       NOT NULL REFERENCES balance_game(post_id),
    user_id   BIGINT       NOT NULL,
    choice    CHAR(1)      NULL,
    voted_at  TIMESTAMPTZ  NULL DEFAULT now(),
    CONSTRAINT ux_balance_vote_post_user UNIQUE (post_id, user_id)

INSERT INTO "user" (
    nickname,
    role,
    signup_completed,
    companion_survey_completed,
    companion_temperature,
    created_at,
    updated_at
)
SELECT
    'dohyun',
    'ADMIN',
    true,
    true,
    100,
    now(),
    now()
    WHERE NOT EXISTS (
    SELECT 1
    FROM "user"
    WHERE nickname = 'dohyun'
);

-- 초보자 오픈채팅방
INSERT INTO chat_room (room_type, title, description, status, created_at, updated_at)
SELECT 'OPEN', '초보자 채팅', NULL, 'ACTIVE', now(), now()
WHERE NOT EXISTS (
    SELECT 1 FROM chat_room WHERE title = '초보자 채팅' AND room_type = 'OPEN'
);
