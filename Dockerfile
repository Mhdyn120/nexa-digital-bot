FROM python:3.11-slim

ENV PYTHONUNBUFFERED=1
WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/*

COPY nexa_digital_render_ready.zip /tmp/nexa_digital_render_ready.zip
RUN unzip -q /tmp/nexa_digital_render_ready.zip -d /app \
    && rm /tmp/nexa_digital_render_ready.zip

WORKDIR /app/ai_super_bot
RUN pip install --no-cache-dir -r requirements.txt

CMD ["python", "main.py"]
