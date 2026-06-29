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

CREATE TABLE IF NOT EXISTS kbo_player (
    player_id BIGSERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    team VARCHAR(50) NOT NULL,
    back_number INT,
    position VARCHAR(30),
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    source VARCHAR(255),
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now(),
    CONSTRAINT ux_kbo_player_name_team UNIQUE (name, team)
);

ALTER TABLE kbo_player
    ADD COLUMN IF NOT EXISTS back_number INT;

CREATE TABLE IF NOT EXISTS kbo_player_embedding (
    player_id BIGINT PRIMARY KEY REFERENCES kbo_player(player_id) ON DELETE CASCADE,
    embedding VECTOR(1536),
    embedding_model VARCHAR(50),
    content_hash VARCHAR(64),
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now()
);

INSERT INTO kbo_player (back_number, name, team, position, status, source)
VALUES
    (0, '곽도규', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (14, '김규성', 'KIA 타이거즈', '내야수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (5, '김도영', 'KIA 타이거즈', '내야수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (37, '김민규', 'KIA 타이거즈', '외야수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (49, '김범수', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (3, '김선빈', 'KIA 타이거즈', '내야수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (42, '김태군', 'KIA 타이거즈', '포수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (10, '김태형', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (27, '김호령', 'KIA 타이거즈', '외야수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (47, '나성범', 'KIA 타이거즈', '외야수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (40, '네일', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (2, '박민', 'KIA 타이거즈', '내야수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (15, '박재현', 'KIA 타이거즈', '외야수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (1, '박정우', 'KIA 타이거즈', '외야수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (29, '변우혁', 'KIA 타이거즈', '내야수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (65, '성영탁', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (63, '시라카와', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (54, '양현종', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (33, '올러', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (16, '윤도현', 'KIA 타이거즈', '내야수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (51, '전상현', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (62, '정해영', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (12, '정현창', 'KIA 타이거즈', '내야수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (11, '조상우', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (39, '최지민', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (26, '카스트로', 'KIA 타이거즈', '외야수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (55, '한재승', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (25, '한준수', 'KIA 타이거즈', '포수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status'),
    (41, '황동하', 'KIA 타이거즈', '투수', 'ACTIVE', 'https://tigers.co.kr/players/entry-status')
ON CONFLICT (name, team)
DO UPDATE SET
    back_number = EXCLUDED.back_number,
    position = EXCLUDED.position,
    status = EXCLUDED.status,
    source = EXCLUDED.source,
    updated_at = now();

DELETE FROM kbo_player
WHERE team = 'KIA 타이거즈'
  AND name NOT IN (
      '곽도규', '김규성', '김도영', '김민규', '김범수', '김선빈', '김태군', '김태형', '김호령',
      '나성범', '네일', '박민', '박재현', '박정우', '변우혁', '성영탁', '시라카와', '양현종',
      '올러', '윤도현', '전상현', '정해영', '정현창', '조상우', '최지민', '카스트로',
      '한재승', '한준수', '황동하'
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

CREATE TABLE IF NOT EXISTS balance_game_embedding (
    post_id BIGINT PRIMARY KEY,
    embedding VECTOR(1536),
    embedding_model VARCHAR(50),
    content_hash VARCHAR(64),
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS balance_vote (
    vote_id   BIGSERIAL    PRIMARY KEY,
    post_id   BIGINT       NOT NULL REFERENCES balance_game(post_id),
    user_id   BIGINT       NOT NULL,
    choice    CHAR(1)      NULL,
    voted_at  TIMESTAMPTZ  NULL DEFAULT now(),
    CONSTRAINT ux_balance_vote_post_user UNIQUE (post_id, user_id)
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
