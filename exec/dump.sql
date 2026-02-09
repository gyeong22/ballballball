
-- =========================================================
-- FULL FIXED SCHEMA (ALL TABLES, SNAKE_CASE)
-- =========================================================
CREATE EXTENSION IF NOT EXISTS vector;

-- =========================
-- TEAM / USER
-- =========================
CREATE TABLE team (
  team_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name VARCHAR NOT NULL,
  code VARCHAR NOT NULL,
  home_stadium_id BIGINT NULL,
  CONSTRAINT fk_team_home_stadium
    FOREIGN KEY (home_stadium_id)
    REFERENCES stadium (stadium_id)
    ON DELETE SET NULL
);

CREATE TABLE team_alias (
  team_alias_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  team_id BIGINT NOT NULL,
  alias VARCHAR(50) NOT NULL,
  normalized_alias VARCHAR(50) NOT NULL,
  CONSTRAINT fk_team_alias_team
    FOREIGN KEY (team_id)
    REFERENCES team (team_id)
    ON DELETE CASCADE
);

CREATE TABLE "user" (
  user_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  favorite_team BIGINT NULL REFERENCES team(team_id),
  email VARCHAR NULL,
  name VARCHAR NULL,
  nickname VARCHAR NULL,
  role VARCHAR(20) DEFAULT 'USER' NOT NULL,
  comment TEXT NULL,
  phone_number VARCHAR NULL,
  phone_verified_at TIMESTAMPTZ NULL,
  profile_image_key VARCHAR NULL,
  baseball_level VARCHAR NULL,
  signup_completed BOOLEAN DEFAULT false NOT NULL,
  companion_survey_completed BOOLEAN DEFAULT false NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
  updated_at TIMESTAMPTZ NULL,
  companion_temperature NUMERIC(4,1) DEFAULT 36.5 NOT NULL,
  fcm_token TEXT NULL
);

-- =========================
-- BOARD / POST / COMMENT
-- =========================
CREATE TABLE board (
  board_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT NULL
);

CREATE TABLE post (
  post_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  author_id BIGINT NOT NULL REFERENCES "user"(user_id),
  board_id BIGINT NOT NULL REFERENCES board(board_id),
  title TEXT NOT NULL,
  content TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
  updated_at TIMESTAMPTZ NULL,
  deleted_at TIMESTAMPTZ NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
);

CREATE INDEX idx_post_board_created_at ON post (board_id, created_at DESC);

CREATE TABLE post_media (
  post_media_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  post_id BIGINT NOT NULL REFERENCES post(post_id) ON DELETE CASCADE,
  media_type VARCHAR(20) NOT NULL,
  media_key VARCHAR NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL
);

CREATE TABLE post_reaction (
  reaction_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES "user"(user_id),
  post_id BIGINT NOT NULL REFERENCES post(post_id) ON DELETE CASCADE,
  reaction_type VARCHAR(20) NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
  deleted_at TIMESTAMPTZ NULL,
  CONSTRAINT uq_post_reaction_user_post UNIQUE (user_id, post_id)
);


CREATE TABLE post_stats (
  post_id BIGINT PRIMARY KEY REFERENCES post(post_id) ON DELETE CASCADE,
  view_count INT DEFAULT 0 NOT NULL,
  like_count INT DEFAULT 0 NOT NULL,
  comment_count INT DEFAULT 0 NOT NULL,
  updated_at TIMESTAMPTZ DEFAULT now() NOT NULL
);

CREATE TABLE post_embedding (
  post_id BIGINT PRIMARY KEY REFERENCES post(post_id) ON DELETE CASCADE,
  embedding vector NOT NULL,
  embedding_model VARCHAR NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
  updated_at TIMESTAMPTZ NULL,
  content_hash VARCHAR NULL
);

-- =========================
-- COMMENT / LIKE 
-- =========================
CREATE TABLE comment (
  comment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  author_id BIGINT NOT NULL REFERENCES "user"(user_id),
  post_id BIGINT NOT NULL REFERENCES post(post_id) ON DELETE CASCADE,
  content TEXT NULL,
  like_count INT NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
  updated_at TIMESTAMPTZ NULL,
  deleted_at TIMESTAMPTZ NULL,
  edited_at TIMESTAMPTZ NULL
);
CREATE INDEX idx_comment_post_created_at ON comment (post_id, created_at ASC);




CREATE TABLE comment_like (
  id BIGSERIAL PRIMARY KEY,
  comment_id BIGINT NOT NULL REFERENCES comment(comment_id) ON DELETE CASCADE,
  user_id BIGINT NOT NULL REFERENCES "user"(user_id),
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  CONSTRAINT ux_comment_like_comment_user UNIQUE (comment_id, user_id)
);


-- =========================
-- BASEBALL / STADIUM / NEWS
-- =========================
CREATE TABLE stadium (
  stadium_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE stadium_alias (
  stadium_alias_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  stadium_id       BIGINT NOT NULL REFERENCES stadium(stadium_id) ON DELETE CASCADE,
  alias            TEXT NOT NULL,
  normalized_alias TEXT NOT NULL
);

CREATE INDEX idx_stadium_alias_normalized
  ON stadium_alias(normalized_alias);

CREATE UNIQUE INDEX uq_stadium_alias_stadium_norm
  ON stadium_alias(stadium_id, normalized_alias);

CREATE TABLE baseball_schedule (
  game_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  game_date TIMESTAMPTZ NOT NULL,
  home_team_name TEXT NOT NULL,
  away_team_name TEXT NOT NULL,
  stadium_name TEXT NOT NULL,
  home_sp_name TEXT NULL,
  away_sp_name TEXT NULL,
  status VARCHAR(20) DEFAULT 'SCHEDULED' NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL
);

DROP TABLE IF EXISTS news CASCADE;

CREATE TABLE news (
    news_id      BIGSERIAL PRIMARY KEY,

    url          TEXT NOT NULL,
    title        TEXT NOT NULL,
    summary      TEXT NULL,
    content      TEXT NULL,
    image_url    TEXT NULL,

    published_at TIMESTAMPTZ NULL,
    fetched_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at   TIMESTAMPTZ NULL,

    CONSTRAINT uq_news_url UNIQUE (url)
);

CREATE INDEX idx_news_published_at
    ON news (published_at DESC, news_id DESC);



-- =========================
-- ONBOARDING
-- =========================
CREATE TABLE onboarding_question (
  question_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  code VARCHAR NOT NULL,
  title VARCHAR NOT NULL,
  answer_type VARCHAR NOT NULL,
  max_select INT DEFAULT 1 NOT NULL,
  display_order INT NOT NULL
);

CREATE TABLE onboarding_option (
  option_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  question_id BIGINT NOT NULL REFERENCES onboarding_question(question_id) ON DELETE CASCADE,
  value_code VARCHAR NOT NULL,
  label VARCHAR NOT NULL,
  display_order INT NOT NULL
);

CREATE TABLE user_onboarding_answer (
  question_id BIGINT NOT NULL REFERENCES onboarding_question(question_id) ON DELETE CASCADE,
  option_id BIGINT NOT NULL REFERENCES onboarding_option(option_id) ON DELETE CASCADE,
  user_id BIGINT NOT NULL REFERENCES "user"(user_id),
  CONSTRAINT pk_user_onboarding_answer PRIMARY KEY (question_id, option_id, user_id)
);

-- =========================
-- COMPANION
-- =========================
CREATE TABLE companions (
  companion_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  host_user_id BIGINT NOT NULL,
  category VARCHAR(20) NOT NULL,
  title VARCHAR NOT NULL,
  content TEXT NOT NULL,
  max_participants INT NOT NULL,
  status VARCHAR DEFAULT 'OPEN' NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL
);

ALTER TABLE companions ADD CONSTRAINT fk_companions_host
  FOREIGN KEY (host_user_id) REFERENCES "user"(user_id);

CREATE TABLE companion_participant (
  companion_participant_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  companion_id BIGINT NOT NULL,
  user_id BIGINT NOT NULL,
  role VARCHAR(20) NOT NULL,
  status VARCHAR(20) NOT NULL,
  joined_at TIMESTAMPTZ NOT NULL
);

ALTER TABLE companion_participant ADD CONSTRAINT fk_cp_companion
  FOREIGN KEY (companion_id) REFERENCES companions(companion_id) ON DELETE CASCADE;
ALTER TABLE companion_participant ADD CONSTRAINT fk_cp_user
  FOREIGN KEY (user_id) REFERENCES "user"(user_id);

CREATE TABLE companion_application (
  companion_application_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  application_id BIGINT NOT NULL,
  companion_id BIGINT NOT NULL,
  message TEXT NULL,
  created_at TIMESTAMPTZ NOT NULL,
  status VARCHAR NOT NULL,
  applied_source TEXT DEFAULT 'LIST' NOT NULL,
  applied_request_id UUID NULL
);

ALTER TABLE companion_application ADD CONSTRAINT fk_ca_companion
  FOREIGN KEY (companion_id) REFERENCES companions(companion_id) ON DELETE CASCADE;

CREATE TABLE companion_tag (
  companion_tag_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  companion_id BIGINT NOT NULL,
  tag_name VARCHAR NOT NULL
);

ALTER TABLE companion_tag ADD CONSTRAINT fk_companion_tag_companion
  FOREIGN KEY (companion_id) REFERENCES companions(companion_id) ON DELETE CASCADE;

CREATE TABLE companion_content_embedding (
  companion_id BIGINT PRIMARY KEY,
  embedding vector NOT NULL,
  embedding_model VARCHAR NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
  updated_at TIMESTAMPTZ NULL,
  content_hash VARCHAR NULL
);

ALTER TABLE companion_content_embedding ADD CONSTRAINT fk_cce_companion
  FOREIGN KEY (companion_id) REFERENCES companions(companion_id) ON DELETE CASCADE;

CREATE TABLE companion_profile_embedding (
  companion_profile_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  companion_id BIGINT NOT NULL,
  companion_avg_embedding vector NOT NULL,
  embedding_model TEXT NULL,
  companion_avg_embedding_count BIGINT DEFAULT 0 NOT NULL,
  updated_at TIMESTAMPTZ DEFAULT now() NOT NULL,
  recipe_version TEXT DEFAULT 'v1' NOT NULL
);

ALTER TABLE companion_profile_embedding ADD CONSTRAINT fk_cpe_companion
  FOREIGN KEY (companion_id) REFERENCES companions(companion_id) ON DELETE CASCADE;

-- =========================
-- CHAT
-- =========================
CREATE TABLE chat_room (
  room_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  companion_id BIGINT NULL REFERENCES companions(companion_id) ON DELETE CASCADE,
  room_type VARCHAR(20) NOT NULL CHECK (room_type IN ('DM', 'GROUP', 'OPEN', 'CHATBOT')),
  title VARCHAR(255) NULL,
  description TEXT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
  updated_at TIMESTAMPTZ NULL
);

CREATE TABLE chat_message (
  message_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  room_id BIGINT NOT NULL REFERENCES chat_room(room_id) ON DELETE CASCADE,
  user_id BIGINT NOT NULL REFERENCES "user"(user_id),
  type VARCHAR(20) NOT NULL CHECK (type IN ('TEXT', 'SYSTEM', 'IMAGE', 'CHATBOT')),
  content TEXT NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL
);

CREATE INDEX idx_chat_message_room_created_at ON chat_message (room_id, created_at DESC);

CREATE TABLE chat_message_image (
  chat_image_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  message_id BIGINT NOT NULL REFERENCES chat_message(message_id) ON DELETE CASCADE,
  image_key VARCHAR NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL
);

CREATE TABLE chat_room_member (
  room_member_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES "user"(user_id),
  room_id BIGINT NOT NULL REFERENCES chat_room(room_id) ON DELETE CASCADE,
  role VARCHAR(20) NULL,
  status VARCHAR(20) NOT NULL,
  last_read_message_id BIGINT NULL REFERENCES chat_message(message_id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
  left_at TIMESTAMPTZ NULL,
  CONSTRAINT uq_chat_room_member_room_user UNIQUE (room_id, user_id)
);

CREATE INDEX idx_chat_room_member_room ON chat_room_member(room_id);
CREATE INDEX idx_chat_room_member_user ON chat_room_member(user_id);


-- =========================
-- TICKET & ATTENDANCE (수정사항 반영)
-- =========================
CREATE TABLE ticket_verification (
  verification_id UUID PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES "user"(user_id),
  status VARCHAR(20) NOT NULL DEFAULT 'PROCESSING',
  image_url TEXT NOT NULL,
  extracted_json JSONB NULL,
  scores_json JSONB NULL,
  reason_code VARCHAR(50) NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  verified_at TIMESTAMPTZ NULL,
  CONSTRAINT ck_ticket_verification_status
    CHECK (status IN ('PROCESSING', 'APPROVED', 'REJECTED', 'REVIEW'))
);

CREATE INDEX idx_ticket_verification_user_id_created_at
  ON ticket_verification(user_id, created_at DESC);
CREATE INDEX idx_ticket_verification_status_created_at
  ON ticket_verification(status, created_at DESC);
  
CREATE TABLE user_attendance (
  attendance_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES "user"(user_id),
  verification_id UUID NOT NULL,
  game_at TIMESTAMPTZ NULL,
  stadium TEXT NULL,
  seat TEXT NULL,
  home_team TEXT NULL,
  away_team TEXT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),

  CONSTRAINT uq_user_attendance_verification_id UNIQUE (verification_id),

  CONSTRAINT fk_user_attendance_verification_id
    FOREIGN KEY (verification_id)
    REFERENCES ticket_verification(verification_id)
    ON DELETE RESTRICT
);

CREATE INDEX idx_user_attendance_user_id_created_at
  ON user_attendance(user_id, created_at DESC);

-- =========================
-- RECOMMEND / AUTH / ETC
-- =========================
CREATE TABLE notification (
  notification_id VARCHAR PRIMARY KEY,
  user_id BIGINT NOT NULL,
  type VARCHAR(20) NOT NULL,
  title VARCHAR NOT NULL,
  content VARCHAR NOT NULL,
  target_type VARCHAR(255) NOT NULL,
  is_read BOOLEAN NOT NULL,
  created_at TIMESTAMPTZ NOT NULL,
  target_id BIGINT NULL
);

ALTER TABLE notification ADD CONSTRAINT fk_notification_user
  FOREIGN KEY (user_id) REFERENCES "user"(user_id);

CREATE TABLE user_embedding (
  user_id BIGINT PRIMARY KEY,
  embedding vector NOT NULL,
  embedding_model VARCHAR NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
  updated_at TIMESTAMPTZ NULL,
  user_hash VARCHAR NULL
);

ALTER TABLE user_embedding ADD CONSTRAINT fk_user_embedding_user
  FOREIGN KEY (user_id) REFERENCES "user"(user_id);

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_profile_emb_hnsw
    ON companion_profile_embedding
        USING hnsw (companion_avg_embedding vector_cosine_ops);

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_content_emb_hnsw
    ON companion_content_embedding
        USING hnsw (embedding vector_cosine_ops);


DROP TABLE IF EXISTS recommend_impression;
CREATE TABLE recommend_impression (
    impression_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    -- 추천 요청 단위 식별자
    request_id UUID NOT NULL,
    session_id UUID NOT NULL,

    -- 추천 대상
    user_id BIGINT NOT NULL,
    companion_id BIGINT NOT NULL,

    -- 노출 순서 (1 ~ N)
    position INT NOT NULL,

    -- =========================
    -- FEATURE SNAPSHOT (A안)
    -- =========================
    sim_user_meeting_profile DOUBLE PRECISION NOT NULL,
    sim_user_meeting_content DOUBLE PRECISION NOT NULL,
    meeting_profile_count INT NOT NULL,
    meeting_age_hours DOUBLE PRECISION NOT NULL,
    remaining_slots INT NOT NULL,

    fit_score DOUBLE PRECISION NULL,

    -- 추천 알고리즘 / 모델 버전
    algo_version TEXT NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),

    CONSTRAINT fk_recommend_impression_user
        FOREIGN KEY (user_id) REFERENCES "user"(user_id),

    CONSTRAINT fk_recommend_impression_companion
        FOREIGN KEY (companion_id) REFERENCES companions(companion_id)
);

CREATE INDEX idx_ri_request_user_companion
ON recommend_impression (request_id, user_id, companion_id);
CREATE INDEX idx_ri_created_at
ON recommend_impression (created_at);
CREATE INDEX idx_ri_user_created_at
ON recommend_impression (user_id, created_at DESC);

CREATE TABLE social_login (
  social_login_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id BIGINT NOT NULL,
  provider VARCHAR NOT NULL,
  provider_user_id VARCHAR NOT NULL,
  name VARCHAR NULL,
  social_email VARCHAR NULL,
  gender VARCHAR(20) NULL,
  age_range VARCHAR NULL,
  birth_year VARCHAR NULL,
  mobile VARCHAR NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL
);

ALTER TABLE social_login ADD CONSTRAINT fk_social_login_user
  FOREIGN KEY (user_id) REFERENCES "user"(user_id);


  
CREATE TABLE dutchpay (
  dutchpay_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  companion_id BIGINT NOT NULL,
  created_by BIGINT NOT NULL,
  title TEXT NOT NULL,
  total_amount BIGINT NOT NULL,
  status VARCHAR(20) DEFAULT 'PROCEEDING' NOT NULL,
  expires_at TIMESTAMPTZ NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL
);

ALTER TABLE dutchpay ADD CONSTRAINT fk_dutchpay_companion
  FOREIGN KEY (companion_id) REFERENCES companions(companion_id);
ALTER TABLE dutchpay ADD CONSTRAINT fk_dutchpay_creator
  FOREIGN KEY (created_by) REFERENCES "user"(user_id);

CREATE TABLE dutchpay_payment (
  dutchpay_payment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  dutchpay_id BIGINT NOT NULL,
  user_id BIGINT NOT NULL,
  amount BIGINT NOT NULL,
  status TEXT DEFAULT 'READY' NOT NULL,
  fail_code TEXT NULL,
  fail_message TEXT NULL,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
  payment_key TEXT NULL,
  order_id TEXT NOT NULL,
  approved_at TIMESTAMPTZ NULL
);

ALTER TABLE dutchpay_payment ADD CONSTRAINT fk_dutchpay_payment_dutchpay
  FOREIGN KEY (dutchpay_id) REFERENCES dutchpay(dutchpay_id) ON DELETE CASCADE;
ALTER TABLE dutchpay_payment ADD CONSTRAINT fk_dutchpay_payment_user
  FOREIGN KEY (user_id) REFERENCES "user"(user_id);

ALTER TABLE dutchpay_payment
ADD CONSTRAINT uq_dutchpay_payment_dutchpay_user
UNIQUE (dutchpay_id, user_id);

CREATE UNIQUE INDEX uq_dutchpay_payment_payment_key_not_null
ON dutchpay_payment (payment_key)
WHERE payment_key IS NOT NULL;

-- -------------------------
-- RECOMMENDATION ACTION LOG
-- -------------------------

CREATE TABLE recommendation_action_log (
                                           action_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                                           request_id UUID NOT NULL,
                                           session_id UUID NOT NULL,
                                           user_id BIGINT NOT NULL,
                                           companion_id BIGINT NOT NULL,
                                           action_type TEXT DEFAULT 'CLICK' NOT NULL,
                                           created_at TIMESTAMPTZ DEFAULT now() NOT NULL
);

ALTER TABLE recommendation_action_log
    ADD CONSTRAINT fk_recommendation_action_log_user
        FOREIGN KEY (user_id) REFERENCES "user"(user_id);

ALTER TABLE recommendation_action_log
    ADD CONSTRAINT fk_recommendation_action_log_companion
        FOREIGN KEY (companion_id) REFERENCES companions(companion_id);


-- -------------------------
-- AR INDOOR NAVIGATION
-- 1) map
CREATE TABLE indoor_map (
                            map_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                            name TEXT NOT NULL,
                            min_x DOUBLE PRECISION NOT NULL,
                            min_y DOUBLE PRECISION NOT NULL,
                            max_x DOUBLE PRECISION NOT NULL,
                            max_y DOUBLE PRECISION NOT NULL,
                            created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
                            updated_at TIMESTAMPTZ DEFAULT now() NOT NULL
);

-- 2) node
CREATE TABLE indoor_node (
                             node_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                             map_id BIGINT NOT NULL REFERENCES indoor_map(map_id) ON DELETE CASCADE,
                             x DOUBLE PRECISION NOT NULL,
                             y DOUBLE PRECISION NOT NULL,
                             created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
                             updated_at TIMESTAMPTZ DEFAULT now() NOT NULL
);
CREATE INDEX idx_indoor_node_map ON indoor_node(map_id);

ALTER TABLE indoor_node ADD COLUMN code TEXT NOT NULL;
CREATE UNIQUE INDEX uq_node_map_code ON indoor_node(map_id, code);

-- 3) edge
CREATE TABLE indoor_edge (
                             edge_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                             map_id BIGINT NOT NULL REFERENCES indoor_map(map_id) ON DELETE CASCADE,
                             from_node_id BIGINT NOT NULL REFERENCES indoor_node(node_id) ON DELETE CASCADE,
                             to_node_id BIGINT NOT NULL REFERENCES indoor_node(node_id) ON DELETE CASCADE,
                             is_bidirectional BOOLEAN DEFAULT TRUE NOT NULL,
                             weight_meters DOUBLE PRECISION NULL,
                             created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
                             updated_at TIMESTAMPTZ DEFAULT now() NOT NULL
);
CREATE INDEX idx_indoor_edge_from ON indoor_edge(map_id, from_node_id);
CREATE INDEX idx_indoor_edge_to ON indoor_edge(map_id, to_node_id);

-- 4) poi
CREATE TABLE indoor_poi (
                            poi_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                            map_id BIGINT NOT NULL REFERENCES indoor_map(map_id) ON DELETE CASCADE,
                            name TEXT NOT NULL,
                            category TEXT NOT NULL,
                            x DOUBLE PRECISION NOT NULL,
                            y DOUBLE PRECISION NOT NULL,
                            nearest_node_id BIGINT NULL REFERENCES indoor_node(node_id),
                            created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
                            updated_at TIMESTAMPTZ DEFAULT now() NOT NULL
);
CREATE INDEX idx_indoor_poi_map ON indoor_poi(map_id);

-- 5) landmark (OCR 매칭 대상)
CREATE TABLE indoor_landmark (
                                 landmark_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                                 map_id BIGINT NOT NULL REFERENCES indoor_map(map_id) ON DELETE CASCADE,
                                 canonical_text TEXT NOT NULL,
                                 aliases JSONB NOT NULL DEFAULT '[]'::jsonb,
                                 x DOUBLE PRECISION NOT NULL,
                                 y DOUBLE PRECISION NOT NULL,
                                 priority INT NOT NULL DEFAULT 0,
                                 created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
                                 updated_at TIMESTAMPTZ DEFAULT now() NOT NULL
);
CREATE INDEX idx_landmark_map ON indoor_landmark(map_id);
CREATE INDEX idx_landmark_text ON indoor_landmark(map_id, canonical_text);

ALTER TABLE indoor_landmark
    ADD COLUMN yaw_deg DOUBLE PRECISION NULL; -- 0~360

ALTER TABLE indoor_landmark
    ADD COLUMN image_key TEXT NULL;

CREATE INDEX idx_landmark_image_key ON indoor_landmark(map_id, image_key);

CREATE UNIQUE INDEX uq_landmark_image_key
    ON indoor_landmark(map_id, image_key)
    WHERE image_key IS NOT NULL;

ALTER TABLE indoor_landmark
    ADD CONSTRAINT chk_landmark_yaw_deg
        CHECK (yaw_deg IS NULL OR (yaw_deg >= 0 AND yaw_deg < 360));

CREATE INDEX idx_landmark_map_image_key
    ON indoor_landmark(map_id, image_key);


-- =========================================================
-- SEED: SSAFY 2F (nodes N0~N9, edges, POIs)
-- - Origin: N0 = (0,0)
-- - Units: meters
-- - UPDATED: coordinates replaced with table (x_m, y_m)
-- =========================================================

BEGIN;

-- 0) node.code 컬럼 추가 (매핑 안 깨지게)
ALTER TABLE indoor_node ADD COLUMN IF NOT EXISTS code TEXT;
CREATE UNIQUE INDEX IF NOT EXISTS uq_indoor_node_map_code ON indoor_node(map_id, code);

-- 1) map 생성
WITH ins_map AS (
    INSERT INTO indoor_map (name, min_x, min_y, max_x, max_y)
        VALUES ('SSAFY 2F', 0, 0, 0, 0)
        RETURNING map_id
),

-- 2) nodes 삽입 (N0~N9)  ✅ updated
     node_src AS (
         SELECT * FROM (VALUES
                            ('N0',  0.00,   0.00),
                            ('N1', -0.07,  -4.68),
                            ('N2', -0.05,  -9.27),
                            ('N3',  7.47,  -4.17),
                            ('N4', -30.13, -8.71),
                            ('N5',  7.06,   3.20),
                            ('N6', 20.00,   3.31),
                            ('N7', 31.04,   3.49),
                            ('N8', 36.49,  -6.91),
                            ('N9', 23.55,  -6.75)
                       ) AS t(code, x, y)
     ),
     ins_nodes AS (
         INSERT INTO indoor_node (map_id, code, x, y)
             SELECT m.map_id, s.code, s.x, s.y
             FROM ins_map m
                      CROSS JOIN node_src s
             RETURNING map_id, node_id, code, x, y
     ),

-- 3) edges 삽입 (weight 자동 계산)
     edge_src AS (
         SELECT * FROM (VALUES
                            ('N0','N1','START → 중앙 진입'),
                            ('N1','N2','좌측 하단 복도'),
                            ('N1','N3','중앙 허브 연결'),
                            ('N2','N4','좌측 끝(막다른 길)'),
                            ('N3','N5','상단 진입 관문'),
                            ('N3','N9','우측 하단 진입'),
                            ('N5','N6','상단 복도'),
                            ('N6','N7','상단 우측'),
                            ('N7','N8','우측 상단 코너'),
                            ('N8','N9','우측 세로 복도')
                       ) AS t(from_code, to_code, note)
     ),
     ins_edges AS (
         INSERT INTO indoor_edge (map_id, from_node_id, to_node_id, is_bidirectional, weight_meters)
             SELECT
                 nfrom.map_id,
                 nfrom.node_id,
                 nto.node_id,
                 TRUE,
                 sqrt( power(nto.x - nfrom.x, 2) + power(nto.y - nfrom.y, 2) )::double precision
             FROM edge_src e
                      JOIN ins_nodes nfrom ON nfrom.code = e.from_code
                      JOIN ins_nodes nto   ON nto.code   = e.to_code
             RETURNING map_id, edge_id
     ),

-- 4) POIs 삽입 (nearest_node_id 매핑) ✅ updated (x,y)
     poi_src AS (
         SELECT * FROM (VALUES
                            -- name, category, x, y, nearest_code, alt_code(미사용)
                            ('211호','ROOM',               29.43,  -7.35, 'N9', NULL),
                            ('212호','ROOM',               19.30,  -7.31, 'N9', NULL),
                            ('213호','ROOM',               11.30,  -7.35, 'N9', NULL),
                            ('214호','ROOM',               -9.53,  -9.17, 'N2', 'N4'),
                            ('215호','ROOM',              -20.08,  -9.17, 'N2', 'N4'),
                            ('216호','ROOM',               -4.70,  -7.32, 'N2', 'N4'),
                            ('221호','ROOM',               14.63,   4.17, 'N6', 'N7'),
                            ('222호','ROOM',              -15.17,  -7.34, 'N2', 'N4'),

                            ('LAB','LAB',                  17.16,   2.36, 'N6', NULL),
                            ('운영실','OFFICE',             22.91,   2.23, 'N6', NULL),
                            ('강사실','OFFICE',             18.79,  -5.17, 'N9', NULL),
                            ('화장실','TOILET',              5.63,   3.99, 'N5', NULL),
                            ('취업지원센터','SUPPORT_CENTER', 26.89,  -7.35, 'N9', NULL),

                            ('휴게실1','LOUNGE',             0.03,  -7.34, 'N2', NULL),
                            ('휴게실2','LOUNGE',            11.35,  -1.81, 'N3', NULL)
                       ) AS t(name, category, x, y, nearest_code, alt_code)
     ),
     ins_pois AS (
         INSERT INTO indoor_poi (map_id, name, category, x, y, nearest_node_id)
             SELECT
                 n.map_id,
                 p.name,
                 p.category,
                 p.x,
                 p.y,
                 n.node_id
             FROM poi_src p
                      JOIN ins_nodes n ON n.code = p.nearest_code
             RETURNING map_id, poi_id
     ),

-- 5) map bounds 업데이트 (nodes+pois 전체 범위)
     bounds AS (
         SELECT
             m.map_id,
             LEAST( MIN(n.x), MIN(p.x) ) AS min_x,
             LEAST( MIN(n.y), MIN(p.y) ) AS min_y,
             GREATEST( MAX(n.x), MAX(p.x) ) AS max_x,
             GREATEST( MAX(n.y), MAX(p.y) ) AS max_y
         FROM ins_map m
                  JOIN ins_nodes n ON n.map_id = m.map_id
                  JOIN indoor_poi p ON p.map_id = m.map_id
         GROUP BY m.map_id
     )
UPDATE indoor_map im
SET min_x = b.min_x,
    min_y = b.min_y,
    max_x = b.max_x,
    max_y = b.max_y,
    updated_at = now()
FROM bounds b
WHERE im.map_id = b.map_id;

UPDATE public.indoor_map SET name = 'SSAFY 2F', min_x = 0, min_y = 0, max_x = 0, max_y = 0, created_at = '2026-02-05 15:21:30.096274 +00:00', updated_at = '2026-02-05 15:21:30.096274 +00:00' WHERE map_id = 1;

COMMIT;

-- =========================================================
-- SEED: indoor_landmark (MVP 6 items)
-- Map: 'SSAFY 2F'
-- UPDATED: coordinates replaced with table (x_m, y_m)
-- =========================================================

BEGIN;

INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, 'LAB', '["LAB", "Lab", "랩", "실습실"]', 17.16, 2.36, 10, '2026-02-05 07:35:08.942383 +00:00', '2026-02-05 07:35:08.942383 +00:00', 180, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '222호', '["222", "222호 ", "2 2 2", "Room 222"]', -15.17, -7.34, 8, '2026-02-05 07:35:08.942383 +00:00', '2026-02-05 07:35:08.942383 +00:00', 0, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '221호', '["221", "221호 ", "2 2 1", "Room 221"]', 14.63, 4.17, 8, '2026-02-05 07:35:08.942383 +00:00', '2026-02-05 07:35:08.942383 +00:00', 0, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '216호', '["216", "216호 ", "2 1 6", "Room 216"]', -4.7, -7.32, 0, '2026-02-05 07:36:53.486398 +00:00', '2026-02-05 07:36:53.486398 +00:00', 0, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '215호', '["215", "215호 ", "2 1 5", "Room 215"]', -20.08, -9.17, 0, '2026-02-05 07:36:53.486398 +00:00', '2026-02-05 07:36:53.486398 +00:00', 180, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '214호', '["214", "214호 ", "2 1 4", "Room 214"]', -9.53, -9.17, 0, '2026-02-05 07:36:53.486398 +00:00', '2026-02-05 07:36:53.486398 +00:00', 180, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '213호', '["213", "213호 ", "2 1 3", "Room 213"]', 11.3, -7.35, 0, '2026-02-05 07:36:53.486398 +00:00', '2026-02-05 07:36:53.486398 +00:00', 180, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '212호', '["212", "212호 ", "2 1 2", "Room 212"]', 19.3, -7.31, 7, '2026-02-05 07:35:08.942383 +00:00', '2026-02-05 07:35:08.942383 +00:00', 180, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '211호', '["211", "211호 ", "2 1 1", "Room 211"]', 29.43, -7.35, 0, '2026-02-05 07:36:53.486398 +00:00', '2026-02-05 07:36:53.486398 +00:00', 180, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '휴게실2', '["휴게실2", "휴 게 실 2"]', 11.35, -1.81, 0, '2026-02-05 07:36:53.486398 +00:00', '2026-02-05 07:36:53.486398 +00:00', 90, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '휴게실1', '["휴게실1", "휴 게 실 21"]', 0.03, -7.34, 0, '2026-02-05 07:36:53.486398 +00:00', '2026-02-05 07:36:53.486398 +00:00', 180, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '취업지원센터', '["취업지원", "취업 지원", "취업지원 센터", "career", "Career Center"]', 26.89, -7.35, 7, '2026-02-05 07:35:08.942383 +00:00', '2026-02-05 07:35:08.942383 +00:00', 180, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '화장실', '["화장실", "W/C", "WC", "toilet", "restroom"]', 5.63, 3.99, 10, '2026-02-05 07:35:08.942383 +00:00', '2026-02-05 07:35:08.942383 +00:00', 0, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '운영실', '["운영실", "운 영 실"]', 22.91, 2.23, 0, '2026-02-05 07:36:53.486398 +00:00', '2026-02-05 07:36:53.486398 +00:00', 180, null);
INSERT INTO public.indoor_landmark (map_id, canonical_text, aliases, x, y, priority, created_at, updated_at, yaw_deg, image_key) VALUES (1, '강사실', '["강사실", "강 사 실"]', 18.79, -5.17, 0, '2026-02-05 07:36:53.486398 +00:00', '2026-02-05 07:36:53.486398 +00:00', 0, null);


COMMIT;

CREATE TABLE event_outbox (
	id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
  aggregate_type VARCHAR(30) NOT NULL,   -- 집계 대상 유형 (POST / COMPANION / USER)
  aggregate_id   BIGINT NOT NULL,         -- 집계 대상 식별자 (게시글 ID / 동행 ID / 유저 ID)
  event_type     VARCHAR(50) NOT NULL,    -- 이벤트 유형 (EMBEDDING_REQUESTED / EMBEDDING_COMPLETED)
  payload        JSONB NOT NULL,           -- 이벤트 상세 데이터 (임베딩 타입, 버전, 원본 수정 시각 등)
  created_at     TIMESTAMPTZ NOT NULL DEFAULT now(), 
                                        -- 이벤트 생성 시각
  published      BOOLEAN NOT NULL DEFAULT false
                                        -- 이벤트 발행 여부 (Kafka 전송 완료 여부)
);

CREATE INDEX idx_event_outbox_unpublished
ON event_outbox (published, created_at);

CREATE INDEX idx_event_outbox_agg
ON event_outbox (aggregate_type, aggregate_id, created_at);














-- dump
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


-- 1. 팀 데이터 삽입
INSERT INTO team (team_id, code, name, home_stadium_id)
OVERRIDING SYSTEM VALUE
VALUES
(1, 'KIA', 'KIA', 7),
(2, 'LG', 'LG', 1),
(3, 'DOOSAN', '두산', 1),
(4, 'SSG', 'SSG', 3),
(5, 'NC', 'NC', 9),
(6, 'LOTTE', '롯데', 8),
(7, 'SAMSUNG', '삼성', 6),
(8, 'HANWHA', '한화', 5),
(9, 'KIWOOM', '키움', 2),
(10, 'KT', 'KT', 4),
(11, 'NONE', '응원하는 팀 없음', NULL)
ON CONFLICT (team_id) DO NOTHING;




-- 2. 팀 별칭 데이터 삽입
-- =========================================================
-- KBO team_alias 권장 세트 (실서비스 최소/안전)
-- - normalized_alias는 소문자 + 공백 유지 기준
-- =========================================================

-- (선택)테이블 내용삭제 
TRUNCATE TABLE team_alias;

-- KIA 타이거즈 (team_id = 1)
INSERT INTO team_alias (team_id, alias, normalized_alias) VALUES
(1, 'KIA', 'kia'),
(1, '기아', '기아'),
(1, '기아타이거즈', '기아타이거즈'),
(1, 'KIA타이거즈', 'kia타이거즈'),
(1, '타이거즈', '타이거즈'),
(1, 'TIGER', 'tiger'),
(1, 'TIGERS', 'tigers'),
(1, 'KIA TIGER', 'kia tiger'),
(1, 'KIA TIGERS', 'kia tigers');

-- LG 트윈스 (team_id = 2)
INSERT INTO team_alias (team_id, alias, normalized_alias) VALUES
(2, 'LG', 'lg'),
(2, '엘지', '엘지'),
(2, 'LG트윈스', 'lg트윈스'),
(2, '트윈스', '트윈스'),
(2, 'TWINS', 'twins'),
(2, 'LG TWINS', 'lg twins');

-- 두산 베어스 (team_id = 3)
INSERT INTO team_alias (team_id, alias, normalized_alias) VALUES
(3, '두산', '두산'),
(3, '두산베어스', '두산베어스'),
(3, 'DOOSAN', 'doosan'),
(3, '베어스', '베어스'),
(3, 'BEARS', 'bears'),
(3, 'DOOSAN BEARS', 'doosan bears');

-- SSG 랜더스 (team_id = 4)
INSERT INTO team_alias (team_id, alias, normalized_alias) VALUES
(4, 'SSG', 'ssg'),
(4, '에스에스지', '에스에스지'),
(4, 'SSG랜더스', 'ssg랜더스'),
(4, '랜더스', '랜더스'),
(4, 'LANDERS', 'landers'),
(4, 'SSG LANDERS', 'ssg landers');

-- NC 다이노스 (team_id = 5)
INSERT INTO team_alias (team_id, alias, normalized_alias) VALUES
(5, 'NC', 'nc'),
(5, '엔씨', '엔씨'),
(5, 'NC다이노스', 'nc다이노스'),
(5, '다이노스', '다이노스'),
(5, 'DINOS', 'dinos'),
(5, 'NC DINOS', 'nc dinos');

-- 롯데 자이언츠 (team_id = 6)
INSERT INTO team_alias (team_id, alias, normalized_alias) VALUES
(6, '롯데', '롯데'),
(6, 'LOTTE', 'lotte'),
(6, '롯데자이언츠', '롯데자이언츠'),
(6, '자이언츠', '자이언츠'),
(6, 'GIANTS', 'giants'),
(6, 'LOTTE GIANTS', 'lotte giants');

-- 삼성 라이온즈 (team_id = 7)
INSERT INTO team_alias (team_id, alias, normalized_alias) VALUES
(7, '삼성', '삼성'),
(7, 'SAMSUNG', 'samsung'),
(7, '삼성라이온즈', '삼성라이온즈'),
(7, '라이온즈', '라이온즈'),
(7, 'LIONS', 'lions'),
(7, 'SAMSUNG LIONS', 'samsung lions');

-- 한화 이글스 (team_id = 8)
INSERT INTO team_alias (team_id, alias, normalized_alias) VALUES
(8, '한화', '한화'),
(8, 'HANWHA', 'hanwha'),
(8, '한화이글스', '한화이글스'),
(8, '이글스', '이글스'),
(8, 'EAGLE', 'eagle'),
(8, 'EAGLES', 'eagles'),
(8, 'HANWHA EAGLES', 'hanwha eagles');

-- 키움 히어로즈 (team_id = 9)
INSERT INTO team_alias (team_id, alias, normalized_alias) VALUES
(9, '키움', '키움'),
(9, 'KIWOOM', 'kiwoom'),
(9, '키움히어로즈', '키움히어로즈'),
(9, '히어로즈', '히어로즈'),
(9, 'HEROES', 'heroes'),
(9, 'KIWOOM HEROES', 'kiwoom heroes');

-- KT 위즈 (team_id = 10)
INSERT INTO team_alias (team_id, alias, normalized_alias) VALUES
(10, 'KT', 'kt'),
(10, '케이티', '케이티'),
(10, 'KT위즈', 'kt위즈'),
(10, '위즈', '위즈'),
(10, 'WIZ', 'wiz'),
(10, 'KT WIZ', 'kt wiz');



-- 3. 구장 데이터 삽입
INSERT INTO stadium(name) VALUES
('잠실야구장'), ('고척스카이돔'), ('인천SSG랜더스필드'), ('수원KT위즈파크'), 
('대전 한화생명 볼파크'), ('대구삼성라이온즈파크'), ('광주KIA챔피언스필드'), 
('사직야구장'), ('창원NC파크')
ON CONFLICT (name) DO NOTHING;

-- 4. 구장 별칭 데이터 삽입 (JOIN 활용 방식)
INSERT INTO stadium_alias (stadium_id, alias, normalized_alias)
SELECT s.stadium_id, v.alias, v.normalized_alias
FROM stadium s JOIN (VALUES
  ('잠실', '잠실'), ('잠실야구장', '잠실'), ('서울잠실', '서울잠실'), ('JAMSIL', 'jamsil')
) AS v(alias, normalized_alias) ON TRUE WHERE s.name = '잠실야구장';

INSERT INTO stadium_alias (stadium_id, alias, normalized_alias)
SELECT s.stadium_id, v.alias, v.normalized_alias
FROM stadium s JOIN (VALUES
  ('고척', '고척'), ('고척스카이돔', '고척스카이돔'), ('고척돔', '고척돔'), ('GOCHEOK', 'gocheok')
) AS v(alias, normalized_alias) ON TRUE WHERE s.name = '고척스카이돔';

INSERT INTO stadium_alias (stadium_id, alias, normalized_alias)
SELECT s.stadium_id, v.alias, v.normalized_alias
FROM stadium s JOIN (VALUES
  ('인천', '인천'), ('문학', '문학'), ('인천SSG랜더스필드', '인천ssg랜더스필드'), ('SSG랜더스필드', 'ssg랜더스필드')
) AS v(alias, normalized_alias) ON TRUE WHERE s.name = '인천SSG랜더스필드';

INSERT INTO stadium_alias (stadium_id, alias, normalized_alias)
SELECT s.stadium_id, v.alias, v.normalized_alias
FROM stadium s JOIN (VALUES
  ('수원', '수원'), ('수원KT위즈파크', '수원kt위즈파크'), ('위즈파크', '위즈파크'), ('SUWON', 'suwon')
) AS v(alias, normalized_alias) ON TRUE WHERE s.name = '수원KT위즈파크';

INSERT INTO stadium_alias (stadium_id, alias, normalized_alias)
SELECT s.stadium_id, v.alias, v.normalized_alias
FROM stadium s JOIN (VALUES
  ('대전', '대전'), ('대전 한화생명 볼파크', '대전한화생명볼파크'), ('한화생명볼파크', '한화생명볼파크'), ('DAEJEON', 'daejeon')
) AS v(alias, normalized_alias) ON TRUE WHERE s.name = '대전 한화생명 볼파크';

INSERT INTO stadium_alias (stadium_id, alias, normalized_alias)
SELECT s.stadium_id, v.alias, v.normalized_alias
FROM stadium s JOIN (VALUES
  ('대구', '대구'), ('대구삼성라이온즈파크', '대구삼성라이온즈파크'), ('라이온즈파크', '라이온즈파크'), ('DAEGU', 'daegu')
) AS v(alias, normalized_alias) ON TRUE WHERE s.name = '대구삼성라이온즈파크';

INSERT INTO stadium_alias (stadium_id, alias, normalized_alias)
SELECT s.stadium_id, v.alias, v.normalized_alias
FROM stadium s JOIN (VALUES
  ('광주', '광주'), ('광주-KIA챔피언스필드', '광주kia챔피언스필드'), ('KIA챔피언스필드', 'kia챔피언스필드'), ('GWANGJU', 'gwangju')
) AS v(alias, normalized_alias) ON TRUE WHERE s.name = '광주-KIA챔피언스필드';

INSERT INTO stadium_alias (stadium_id, alias, normalized_alias)
SELECT s.stadium_id, v.alias, v.normalized_alias
FROM stadium s JOIN (VALUES
  ('사직', '사직'), ('사직야구장', '사직'), ('부산', '부산'), ('SAJIK', 'sajik')
) AS v(alias, normalized_alias) ON TRUE WHERE s.name = '사직야구장';

INSERT INTO stadium_alias (stadium_id, alias, normalized_alias)
SELECT s.stadium_id, v.alias, v.normalized_alias
FROM stadium s JOIN (VALUES
  ('창원', '창원'), ('창원NC파크', '창원nc파크'), ('NC파크', 'nc파크'), ('CHANGWON', 'changwon')
) AS v(alias, normalized_alias) ON TRUE WHERE s.name = '창원NC파크';

-- 1. onboarding_question

INSERT INTO onboarding_question (code, title, answer_type, max_select, display_order)
VALUES
-- MBTI (축 분리)
('MBTI_EI', 'E / I', 'SINGLE', 1, 1),
('MBTI_NS', 'N / S', 'SINGLE', 1, 2),
('MBTI_FT', 'F / T', 'SINGLE', 1, 3),
('MBTI_JP', 'J / P', 'SINGLE', 1, 4),

-- 일반 설문
('VIEW_STYLE', '관람은 이렇게!', 'SINGLE', 1, 5),
('FIRST_MEET', '초면 동행은 어때요?', 'SINGLE', 1, 6),
('AFTER_GAME', '경기 끝나고 뒷풀이 좋아하세요?', 'SINGLE', 1, 7),
('PHOTO_VIDEO', '사진/ 영상 찍는거 좋아하세요?', 'SINGLE', 1, 8),
('FOOD_STYLE', '음식은 혼자파? 같이파?', 'SINGLE', 1, 9),
('MATCH_PRIORITY', '동행을 구할 때 중요 요소(최대 2개 선택)', 'MULTI', 2, 10);

-- 2. onboarding_option
-- MBTI_EI
INSERT INTO onboarding_option (question_id, value_code, label, display_order)
SELECT q.question_id, v.value_code, v.label, v.display_order
FROM onboarding_question q
JOIN (VALUES
  ('E', 'E', 1),
  ('I', 'I', 2)
) AS v(value_code, label, display_order)
  ON q.code = 'MBTI_EI';

-- MBTI_NS
INSERT INTO onboarding_option (question_id, value_code, label, display_order)
SELECT q.question_id, v.value_code, v.label, v.display_order
FROM onboarding_question q
JOIN (VALUES
  ('N', 'N', 1),
  ('S', 'S', 2)
) AS v(value_code, label, display_order)
  ON q.code = 'MBTI_NS';

-- MBTI_FT
INSERT INTO onboarding_option (question_id, value_code, label, display_order)
SELECT q.question_id, v.value_code, v.label, v.display_order
FROM onboarding_question q
JOIN (VALUES
  ('F', 'F', 1),
  ('T', 'T', 2)
) AS v(value_code, label, display_order)
  ON q.code = 'MBTI_FT';

-- MBTI_JP
INSERT INTO onboarding_option (question_id, value_code, label, display_order)
SELECT q.question_id, v.value_code, v.label, v.display_order
FROM onboarding_question q
JOIN (VALUES
  ('J', 'J', 1),
  ('P', 'P', 2)
) AS v(value_code, label, display_order)
  ON q.code = 'MBTI_JP';

-- VIEW_STYLE
INSERT INTO onboarding_option (question_id, value_code, label, display_order)
SELECT q.question_id, v.value_code, v.label, v.display_order
FROM onboarding_question q
JOIN (VALUES
  ('QUIET', '조용히 경기 흐름을 보는 편이에요', 1),
  ('CHEER', '응원에 적극 참여하는 편이에요', 2),
  ('BOTH', '상황에 따라 둘 다 괜찮아요', 3)
) AS v(value_code, label, display_order)
  ON q.code = 'VIEW_STYLE';

-- FIRST_MEET
INSERT INTO onboarding_option (question_id, value_code, label, display_order)
SELECT q.question_id, v.value_code, v.label, v.display_order
FROM onboarding_question q
JOIN (VALUES
  ('UNCOMFORTABLE', '불편해요', 1),
  ('OK', '상황에 따라 괜찮아요', 2),
  ('LIKE', '오히려 좋아요', 3)
) AS v(value_code, label, display_order)
  ON q.code = 'FIRST_MEET';

-- AFTER_GAME
INSERT INTO onboarding_option (question_id, value_code, label, display_order)
SELECT q.question_id, v.value_code, v.label, v.display_order
FROM onboarding_question q
JOIN (VALUES
  ('GO_HOME', '최대한 빨리 집에 갈래요', 1),
  ('AFTERPARTY', '무조건 뒷풀이는 가야죠', 2),
  ('ANY', '둘다 상관 없어요', 3)
) AS v(value_code, label, display_order)
  ON q.code = 'AFTER_GAME';

-- PHOTO_VIDEO
INSERT INTO onboarding_option (question_id, value_code, label, display_order)
SELECT q.question_id, v.value_code, v.label, v.display_order
FROM onboarding_question q
JOIN (VALUES
  ('RARE', '거의 하지 않아요', 1),
  ('SOMETIMES', '가끔 기록용으로 해요', 2),
  ('OFTEN', '많이 하는 편이에요', 3)
) AS v(value_code, label, display_order)
  ON q.code = 'PHOTO_VIDEO';

-- FOOD_STYLE
INSERT INTO onboarding_option (question_id, value_code, label, display_order)
SELECT q.question_id, v.value_code, v.label, v.display_order
FROM onboarding_question q
JOIN (VALUES
  ('ALONE', '혼자 먹고 싶어요', 1),
  ('TOGETHER', '같이 먹고 싶어요', 2),
  ('ANY', '둘다 상관 없어요', 3)
) AS v(value_code, label, display_order)
  ON q.code = 'FOOD_STYLE';

-- MATCH_PRIORITY (MULTI)
INSERT INTO onboarding_option (question_id, value_code, label, display_order)
SELECT q.question_id, v.value_code, v.label, v.display_order
FROM onboarding_question q
JOIN (VALUES
  ('CHEER_STYLE', '응원 스타일이 잘 맞나요?', 1),
  ('TALK', '대화 하는걸 좋아하나요?', 2),
  ('PHOTO', '사진(기록)광인가요?', 3),
  ('SAME_GENDER', '같은 성별인가요?', 4)  
) AS v(value_code, label, display_order)
  ON q.code = 'MATCH_PRIORITY';

```