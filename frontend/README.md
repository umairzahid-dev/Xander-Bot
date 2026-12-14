# Xander Bot frontend

This Next.js app is part of the Xander Bot project. From the `xander-bot` folder, run `.\run.ps1` to install dependencies and start the frontend and FastAPI backend.

Open <http://localhost:3000> after startup. The frontend calls FastAPI through its same-origin `/api/ai/*` routes. Its server-only settings are in `frontend/.env.local` and are prepared by the launcher.

To run only the frontend manually, use `npm install` and `npm run dev` in this folder after starting the backend on port 8000.
