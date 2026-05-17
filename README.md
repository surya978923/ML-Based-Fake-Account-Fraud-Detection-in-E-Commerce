# Machine Learning for Fake Account and Fraud Detection in Web Platforms

## Overview
This project is a web-based e-commerce security system that detects fake or fraudulent user accounts using machine learning. It includes:
- FastAPI backend
- MySQL (SQLAlchemy) for data storage
- ML pipeline (scikit-learn / XGBoost)
- Frontend (HTML/CSS/JS)
- Visualization with Matplotlib/Seaborn for offline analysis

## Tech Stack
- FastAPI, Uvicorn
- Python: Pandas, NumPy, scikit-learn, XGBoost, joblib
- SQLAlchemy 2.0 with PyMySQL
- MySQL database
- Frontend: HTML, CSS, JavaScript

## Setup
1. Create and configure `.env` from `.env.example`.
2. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
3. Run the API:
   ```bash
   uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
   ```

## API Endpoints
- `GET /api/health`: Health check
- `GET /api/accounts`: List accounts
- `POST /api/accounts`: Create account { name, ecommerce_site_name, comment }
- `POST /api/predict`: Score an account and store prediction

## Frontend
A simple form with fields `id`, `name`, `ecommerce_site_name`, `comment` is provided in `frontend/index.html`.

## Training the Model
1. Place your labeled CSV at `data/sample.csv` with columns like: `name,ecommerce_site_name,comment,is_fraud`.
2. Run:
   ```bash
   python ml/train.py --data data/sample.csv --out_dir models
   ```
3. The API will load `models/model.joblib` and `models/preprocessor.joblib` automatically if present.

## Notes
- Tables are auto-created at startup.
- Adjust CORS via `ALLOWED_ORIGINS` in `.env`.
