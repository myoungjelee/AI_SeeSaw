@echo off
echo 📦 [1/5] 백엔드 환경 설정...
cd backend
python -m venv .venv
call .venv\Scripts\activate
pip install -r requirements.txt

echo 📄 .env 파일을 생성하거나 확인하세요 (backend\.env)

echo 🚀 백엔드 서버 실행 중...
start cmd /k "uvicorn main:app --reload"

cd ..

echo 🌐 [2/5] 프론트엔드 환경 설정...
cd frontend
npm install

echo 🧪 [3/5] 프론트엔드 서버 실행 중...
start cmd /k "npm run dev"
