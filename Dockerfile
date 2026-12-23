FROM python:3.12-slim

WORKDIR /app

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1

# TA-Lib >= 0.8.4 ships official static-linked binary wheels (manylinux/arm64),
# eliminating legacy ta-lib-0.4.0 C source compilation.
COPY requirements.txt .
RUN pip install --upgrade pip setuptools wheel && \
    pip install -r requirements.txt

COPY . .

EXPOSE 5678

CMD ["python", "app.py"]