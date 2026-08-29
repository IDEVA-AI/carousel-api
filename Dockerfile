FROM python:3.12-slim-bookworm

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt \
 && playwright install --with-deps chromium \
 && rm -rf /root/.cache/pip /tmp/* /var/lib/apt/lists/*

COPY . .

RUN mkdir -p /app/historico

ENV PORT=8765
ENV PYTHONUNBUFFERED=1

EXPOSE 8765

CMD ["uvicorn", "server:app", "--host", "0.0.0.0", "--port", "8765"]
