# Xander Bot

Xander Bot is a restaurant support chat app with a FastAPI + LangGraph backend and a Next.js frontend.

## Run on Windows

Requirements: Python 3.11+, `uv`, Node.js 22+, and a Groq API key.

1. Put `GROQ_API_KEY=your-key` in `Class Project 2/.env` (the folder containing `xander-bot`). The backend reads that file automatically; the key stays server-side.
2. Open PowerShell in this `xander-bot` folder and run:

   ```powershell
   .\run.ps1
   ```

The script creates a local backend auth key and matching frontend settings, installs dependencies, then opens a terminal for each server. Visit <http://localhost:3000>. The API is at <http://localhost:8000/docs>.

To stop the app, close both server terminals. Local credentials and generated databases are excluded by `.gitignore`.

## Run manually

Backend terminal:

```powershell
cd backend
uv sync
uv run fastapi dev main.py
```

Frontend terminal:

```powershell
cd frontend
npm install
npm run dev
```

For manual setup, set `AUTHENTICATED_KEY` in `backend/.env` and use the same value as `BACKEND_API_KEY` in `frontend/.env.local`. Set `BACKEND_URL=http://localhost:8000` in the frontend env file.
