# ─── NEXUS AI — production image ───────────────────────────────────
FROM python:3.12-slim AS base

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

# system deps kept minimal (scikit-learn/numpy ship wheels)
RUN apt-get update && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/*

COPY pyproject.toml README.md ./
COPY nexus ./nexus
COPY main.py ./

RUN pip install --upgrade pip && pip install .

# non-root runtime user
RUN useradd --create-home --uid 1001 nexus \
    && mkdir -p /app/data && chown -R nexus:nexus /app
USER nexus

ENV NEXUS_DATA_DIR=/app/data \
    NEXUS_ENVIRONMENT=production \
    NEXUS_LOG_JSON=true

EXPOSE 8000

HEALTHCHECK --interval=30s --timeout=5s --start-period=40s --retries=3 \
    CMD curl -sf http://localhost:8000/api/v1/system/health || exit 1

CMD ["uvicorn", "nexus.api.app:app", "--host", "0.0.0.0", "--port", "8000"]
