# Xander Bot backend

This FastAPI backend is part of the Xander Bot app. From the `xander-bot` folder, run `.\run.ps1` to set up the local environment and start both services.

Manual start from this folder:

```powershell
uv sync
uv run fastapi dev main.py
```

`GROQ_API_KEY` is read from `Class Project 2/.env`. The launcher creates a local `AUTHENTICATED_KEY` in `backend/.env`; the frontend proxy uses the matching value from `frontend/.env.local`.
