FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    ABTOOL_DATA=/tmp/papervoice-library

WORKDIR /app

COPY pyproject.toml ./
COPY papervoice ./papervoice

RUN pip install --no-cache-dir .

CMD ["sh", "-c", "exec uvicorn papervoice.hosted:app --host 0.0.0.0 --port ${PORT:-8080}"]
