
# Deployment Options (Production-ready hints)

This project includes Dockerfiles for both backend and frontend and a `docker-compose.yml` for local one-command startup.

## Local (Docker Compose)
1. Build and start:
   ```bash
   docker-compose up --build -d
   ```
2. Backend will be at `http://localhost:8000`, frontend at `http://localhost:3000`.

## Deploy to Render (managed / easy)
1. Create a new **Web Service** on Render for the backend:
   - Connect your GitHub repo (push this project to GitHub first).
   - Build command: `docker build -t loan-optimizer-backend ./backend && docker push loan-optimizer-backend`
   - Start command (Render's Docker support will run the Dockerfile automatically) — or use Render's Docker option to build from Dockerfile.
   - Expose port `8000`.
2. For the frontend, create a **Static Site** on Render using the `frontend` folder, or create a Web Service that uses the frontend Dockerfile and serves on port `80`.

## Deploy to DigitalOcean App Platform
1. Push to GitHub and create an App on DigitalOcean.
2. Add two components (Backend as a Docker service using `backend/Dockerfile`, Frontend as a static site or Docker image using `frontend/Dockerfile`).
3. Set environment variables and scale as needed.

## VPS (Ubuntu) Quick Steps
1. Clone the repo on your server and install Docker & Docker Compose.
2. Run `docker-compose up -d --build`.
3. Use Nginx reverse proxy to map domains and enable HTTPS via Certbot.

## Notes & Security
- Do not expose backend open to the public without CORS or authentication configuration. Add an API key or OAuth for production.
- Use environment variables for any secrets (e.g., cloud OCR keys).
- Consider switching OCR to Google Vision / AWS Textract (store credentials in secrets manager).
