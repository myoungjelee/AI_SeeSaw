# 🧠 SISO (See-Saw) - Balanced News & Intelligence Platform

> 정보의 불균형을 넘어, **관점의 균형**으로  
> AI 기반 뉴스 키워드 분석 및 산업/직무 인사이트 제공 서비스

---

## 📁 프로젝트 구조

```
.
├── frontend/                # Remix 기반 프론트엔드
│   ├── app/
│   ├── public/
│   └── ...
├── backend/                 # FastAPI 기반 백엔드
│   ├── main.py             # 전체 워크플로우 구현 (뉴스 수집/키워드 추출 등)
│   └── ...
├── .env                    # 민감 정보 (API 키 등)
├── .gitignore              # 발표자료 및 개인 파일 제외 설정
└── README.md               # 프로젝트 설명
```

---

## 🚀 주요 기능

| 기능                         | 설명 |
|------------------------------|------|
| 🔍 **주간 키워드 분석**       | DeepSearch 뉴스 API 기반 주간 핵심 키워드 추출 (GPT-4o 사용) |
| 🌐 **글로벌 트렌드 수집**     | 구글 트렌드 기반 다국가별 실시간 검색어 추출 + GPT 해설 |
| 💬 **직무/산업별 인사이트**   | NCS 기반 RAG 검색 + GPT 분석으로 직무별 핵심 분석 제공 |
| 📰 **키워드별 뉴스 조회**     | 선택된 키워드에 대해 관련 기사 수집 및 요약 제공 |
| 📩 **이메일 구독 시스템**     | 주간 인사이트를 이메일로 자동 발송 (SMTP 연동) |

---

## 🔧 기술 스택

- **프론트엔드**: Remix, TypeScript, TailwindCSS, Vercel
- **백엔드**: FastAPI, Python 3.11, Azure OpenAI, DeepSearch API
- **기타**: RSS, Google Trends (Selenium), GPT-4o, dotenv, logging, email(SMTP)

---

## 📦 설치 및 실행

### 1. 백엔드 (FastAPI)

```bash
cd backend
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\Scripts\activate
pip install -r requirements.txt

# .env 파일 작성 (.env.example 참고)
uvicorn main:app --reload
```

### 2. 프론트엔드 (Remix)

```bash
cd frontend
npm install
npm run dev
```

> 프론트는 기본적으로 `http://localhost:3000`, 백엔드는 `http://localhost:8000`에서 작동합니다.

---

## 🔐 환경 변수 예시 (`.env`)

```
# Azure OpenAI
AZURE_OPENAI_API_KEY=sk-...
AZURE_OPENAI_ENDPOINT=https://...
AZURE_OPENAI_DEPLOYMENT=gpt-4o
AZURE_OPENAI_API_VERSION=2025-01-01-preview

# DeepSearch
DEEPSEARCH_API_KEY=...

# 이메일 (Gmail SMTP)
EMAIL_USER=your@email.com
EMAIL_PASSWORD=your_app_password
```

---

## 📄 발표자료 및 민감 파일 관리

`.gitignore`에 다음 항목이 포함되어 발표자료나 민감 정보가 커밋되지 않도록 관리합니다:

- `.env`, `.env.*`
- `*.pptx`, `presentation`, `slides/`, `docs/`
- `.venv/`, `node_modules/`, `build/`, `*.log`


---

## 🛠 빠른 실행 방법

아래 스크립트를 실행하면 백엔드와 프론트엔드를 자동으로 설치하고 실행할 수 있습니다:

```bash
bash setup.sh
```

> `setup.sh` 파일을 프로젝트 루트에 저장한 후 실행하세요. (Windows 사용자는 `setup.bat` 별도 제공)

