# 🍎 AAPL Stock Dashboard | RUN AS PYTHON FILE OR WITH DOCKER

An interactive stock dashboard built with **Python** and **Streamlit** to analyze Apple Inc. (AAPL) stock performance from 2016 to 2026.

---
## 🌐 Live Demo
[View Dashboard](https://applemetrics.streamlit.app/)

## 📸 Preview

> A clean, interactive dashboard with yearly filters, metric cards, and price/volume charts.

---

## 📊 Features

- 🗓️ **Year Filter** — Explore stock data by a specific year (2016–2026)
- 📈 **Metric Cards** — Max High, Min Low, and Highest Close for the selected year
- 📉 **Line Chart** — Daily High price trend for the selected year
- 📊 **Bar Chart** — Daily trading volume for the selected year
- 📋 **Raw Data Toggle** — View the underlying data with a checkbox
- ⬇️ **CSV Download** — Export the full dataset directly from the dashboard
- 📌 **About Section** — Dataset info, column descriptions, date coverage and tools used

---

## 🛠️ Tools Used

| Tool | Purpose |
|------|---------|
| **Python** | Core programming language |
| **Pandas** | Data loading and manipulation |
| **Streamlit** | Dashboard framework and visualizations |
| **Docker** | Containerized, one-command setup |

---

## 📁 Project Structure

```
AppleStockMetrics/
├── app.py                 # Main Streamlit dashboard
├── aapl_cleaned.csv       # Cleaned AAPL stock data
├── analysis.ipynb         # Data cleaning and analysis notebook
├── requirements.txt       # Dashboard dependencies (streamlit, pandas)
├── Dockerfile             # Container image definition
├── docker-compose.yml     # One-command run setup
├── .dockerignore          # Files excluded from the image
└── README.md              # Project documentation
```

---

## 🚀 Run Locally

**1. Clone the repo**
```bash
git clone https://github.com/bedahmilton/AppleStockMetrics.git
cd AppleStockMetrics
```

**2. Install dependencies**
```bash
pip install -r requirements.txt
```

**3. Run the app**
```bash
streamlit run app.py
```

---

## 🐳 Run with Docker

No Python setup needed. Docker packages the app, its dependencies and the dataset into one image.

**Prerequisite:** [Docker Desktop](https://www.docker.com/products/docker-desktop/) installed and running.

**1. Clone the repo**
```bash
git clone https://github.com/bedahmilton/AppleStockMetrics.git
cd AppleStockMetrics
```

**2. Start the dashboard**
```bash
docker compose up --build
```

**3. Open it in your browser**

[http://localhost:8501](http://localhost:8501)

**4. Stop it**

Press `Ctrl+C`, then clean up:
```bash
docker compose down
```

### Without Compose

```bash
docker build -t applestockmetrics:2.0 .
docker run -p 8501:8501 applestockmetrics:2.0
```

### Docker Details

| Detail | Info |
|--------|------|
| **Base image** | `python:3.14-slim` |
| **Runs as** | Non-root user (`appuser`) |
| **Port** | 8501 |
| **Image size** | 823MB on disk, 183MB compressed (down from 1.12GB) |

The image shrank by trimming `requirements.txt` to the two packages the dashboard imports (`streamlit` and `pandas`) and leaving the notebook tooling out. Most of what remains is Streamlit's own dependencies, mainly pyarrow, pandas and numpy.

### Refreshing the data

The dashboard reads `aapl_cleaned.csv`, which is copied into the image at build time. To update the data, rerun `analysis.ipynb` to regenerate the CSV, then rebuild with `docker compose up --build`.

---

## 📦 Key Dependencies

```
streamlit
pandas
```

---

## 📅 Dataset

| Field | Details |
|-------|---------|
| **Ticker** | AAPL (Apple Inc.) |
| **Exchange** | NASDAQ |
| **Currency** | USD |
| **Data Range** | 2016 – 2026 |
| **Frequency** | Daily |
| **Source** | Yahoo Finance |

---

## 🧹 Data Cleaning

Data was cleaned and prepared in [`analysis.ipynb`](analysis.ipynb). The notebook covers:

- Loading raw AAPL data from Yahoo Finance
- Handling multi-level column headers
- Parsing date index to datetime format
- Exporting the cleaned dataset as `aapl_cleaned.csv`

---

## 👤 Author

**Milton Bedah**

- 🐙 GitHub: [bedahmilton](https://github.com/bedahmilton)
- 📧 Email: bedah.dev@gmail.com

---

## 📄 License

© 2026 Milton Bedah. All Rights Reserved.

> Data sourced from Yahoo Finance. For educational purposes only.
