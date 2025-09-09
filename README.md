# Loan Optimizer (React + FastAPI)

A minimal full-stack web app that:
- Accepts a loan sanction letter or account statement (PDF/image)
- Extracts key values (principal, rate, tenure, EMI) via PDF text/optional OCR
- Simulates extra EMI and/or one-time prepayment
- Suggests how much extra EMI is needed to finish in a target X years

## Quick Start

### 1) Backend (FastAPI)
```bash
cd backend
python -m venv .venv && . .venv/bin/activate  # Windows: .venv\Scripts\activate
pip install -r requirements.txt
uvicorn main:app --reload --port 8000
```
> Note: OCR paths use `pytesseract` + `PyMuPDF`. You may need system packages:
> - Tesseract OCR engine (system-level) — optional but recommended for image/scanned PDFs.
> - Poppler not required; we use pdfplumber and PyMuPDF.

### 2) Frontend (React via CDN, no build step)
Just open `frontend/index.html` in your browser.
- In the app, set API Base URL to `http://127.0.0.1:8000` (or your server URL), click **Save**.
- Upload a document, review parsed fields, then run simulation.

## Endpoints

- `POST /api/parse` — multipart file field `file`
  - Response: `{ ok, parsed: {principal, annual_rate, tenure_months, emi, outstanding_principal}, raw_preview }`

- `POST /api/simulate` — JSON body:
```json
{
  "principal": 4000000,
  "annual_rate": 8.5,
  "tenure_months": 240,
  "current_emi": null,
  "extra_monthly": 5000,
  "one_time_prepayment": 300000,
  "prepay_month_index": 12,
  "target_years": 10
}
```
  - Returns base plan, with-extra plan, and (optionally) extra needed to hit target years.

## Notes

- Parsing uses simple regex heuristics and supports Indian number formats and units (lakh/crore). It’s best-effort; users can edit fields before simulating.
- For production-grade OCR & parsing:
  - Swap in Google Cloud Vision / AWS Textract and a stronger field extractor (e.g., spaCy/LLM prompts with few-shot parsing).
- Amortization caps the returned schedule sample to the first 360 months to keep payloads light.


## Docker / Production
Run `docker-compose up --build -d` in the project root to run both frontend and backend as containers.


## Production automation
- A GitHub Actions workflow is added at `.github/workflows/ci-build-push.yml` to build and push Docker images to DockerHub and optionally trigger Render deploys.
- Create GitHub secrets: `DOCKERHUB_USERNAME`, `DOCKERHUB_TOKEN`, `DOCKERHUB_REPO` (e.g. user/repo), and optionally `RENDER_API_KEY`, `RENDER_SERVICE_ID`.
- Use `deploy.sh` locally to build & push images.

## Enabling features
- API key: set `REQUIRE_API_KEY=1` and `API_KEY` in your environment or docker-compose when running in production.
- OCR: set `OCR_PROVIDER=google` or `OCR_PROVIDER=aws` and provide required credentials. Google Vision requires `GOOGLE_APPLICATION_CREDENTIALS` env path with JSON key. AWS requires standard AWS env vars.
