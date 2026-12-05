FROM python:3.14-slim

LABEL app="AppleStockMetrics" \
      version="1.1.0" \
      maintainer="bedah.dev@gmail.com"

WORKDIR /app

# Create the non-root user 
RUN useradd -m appuser

# Install dependencies first so Docker can cache this layer
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the app code, setting ownership during the copy
COPY --chown=appuser:appuser . .

USER appuser

EXPOSE 8501

CMD ["streamlit", "run", "app.py", "--server.address=0.0.0.0", "--server.port=8501"]
