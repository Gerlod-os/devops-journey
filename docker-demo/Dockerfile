FROM python:3.12-slim

WORKDIR /app

RUN useradd -m -u 10001 appuser

COPY index.html /app

USER appuser

CMD ["python3", "-m", "http.server", "8091"]
