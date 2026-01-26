-- BaseTimeEntity 공통 컬럼 정책
-- created_at: NOT NULL + DEFAULT now()
-- updated_at: NULL 허용

DO $$
DECLARE
r RECORD;
BEGIN
FOR r IN
SELECT table_name
FROM information_schema.columns
WHERE column_name = 'created_at'
  AND table_schema = 'public'
    LOOP
        EXECUTE format(
            'ALTER TABLE %I ALTER COLUMN created_at SET DEFAULT now()',
            r.table_name
        );
END LOOP;

FOR r IN
SELECT table_name
FROM information_schema.columns
WHERE column_name = 'updated_at'
  AND table_schema = 'public'
    LOOP
        EXECUTE format(
            'ALTER TABLE %I ALTER COLUMN updated_at DROP NOT NULL',
            r.table_name
        );
END LOOP;
END $$;
