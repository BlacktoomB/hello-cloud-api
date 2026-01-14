FROM python:3.11-slim

# Prevents Python from writing pyc files and buffers
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Install dependencies first (better caching)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy app code
COPY main.py .

# Expose the port FastAPI will run on
EXPOSE 8000

# Default environment (you can override)
ENV APP_ENV=local

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
