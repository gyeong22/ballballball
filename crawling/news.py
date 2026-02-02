import os, re, json
from urllib.parse import urlparse
from bs4 import BeautifulSoup
from playwright.sync_api import sync_playwright
import psycopg

TEST_URL = "https://m.sports.naver.com/kbaseball/article/468/0001210965"
DB_DSN = os.getenv("DB_DSN", "postgresql://ball3:ball3@localhost:5432/postgres")

ARTICLE_RE = re.compile(r"^/[^/]+/article/(\d+)/(\d+)$")

def parse_ids_from_url(url: str) -> tuple[int, str]:
    path = urlparse(url).path
    m = ARTICLE_RE.match(path)
    if not m:
        raise ValueError(f"unexpected article url path: {path}")
    return int(m.group(1)), m.group(2)

def filter_image_urls(urls: list[str]) -> list[str]:
    out = []
    for u in urls:
        if not u or not u.startswith("http"):
            continue
        host = urlparse(u).netloc
        allowed_hosts = {"mimgnews.pstatic.net", "imgnews.pstatic.net", "phinf.pstatic.net"}
        if host not in allowed_hosts:
            continue
        if "office_logo" in u:
            continue
        if "gnb" in u or "banner" in u or "promo" in u:
            continue
        out.append(u)
    return list(dict.fromkeys(out))

def parse_article_mobile(page, url: str) -> dict | None:
    press_id, article_id = parse_ids_from_url(url)

    page.goto(url, wait_until="networkidle")
    soup = BeautifulSoup(page.content(), "html.parser")

    # 제목
    title = None
    for sel in ["h2", "h3", "header h2", "header h3", "title"]:
        el = soup.select_one(sel)
        if el and el.get_text(strip=True):
            title = el.get_text(" ", strip=True)
            break
    if not title:
        return None

    # 본문
    content = ""
    content_el = None
    for sel in ["article", ".newsct_article", "#newsEndContents", "#content"]:
        el = soup.select_one(sel)
        if el:
            txt = el.get_text("\n", strip=True)
            if txt and len(txt) > 50:
                content = txt
                content_el = el
                break
    if len(content) < 30:
        return None

    # 이미지: 본문 영역 내 img만 + 필터
    imgs = []
    if content_el:
        for img in content_el.select("img"):
            src = img.get("src") or img.get("data-src")
            if src and src.startswith("http"):
                imgs.append(src)
    imgs = filter_image_urls(imgs)

    return {
        "press_id": press_id,
        "article_id": article_id,
        "url": url,
        "title": title,
        "content": content,
        "image_urls": json.dumps(imgs, ensure_ascii=False),
        "published_at": None,  # 일단 비워두고(다음 단계에서 meta/time 파싱 붙이면 됨)
    }

UPSERT_SQL = """
INSERT INTO news (
  press_id, article_id, url, title, content, image_urls,
  published_at, updated_at
) VALUES (
  %(press_id)s, %(article_id)s, %(url)s, %(title)s, %(content)s, %(image_urls)s::jsonb,
  %(published_at)s, now()
)
ON CONFLICT (press_id, article_id)
DO UPDATE SET
  url = EXCLUDED.url,
  title = EXCLUDED.title,
  content = EXCLUDED.content,
  image_urls = EXCLUDED.image_urls,
  published_at = EXCLUDED.published_at,
  updated_at = now()
;
"""

def upsert_news(conn, item: dict):
    with conn.cursor() as cur:
        cur.execute(UPSERT_SQL, item)

if __name__ == "__main__":
    with psycopg.connect(DB_DSN) as conn:
        conn.autocommit = False

        with sync_playwright() as p:
            browser = p.chromium.launch(headless=True)
            page = browser.new_page()

            item = parse_article_mobile(page, TEST_URL)
            if not item:
                raise RuntimeError("parse failed")

            upsert_news(conn, item)
            conn.commit()

            print("✅ upsert ok:", (item["press_id"], item["article_id"]))
            print("title:", item["title"])
            print("images:", len(json.loads(item["image_urls"])))

            browser.close()
