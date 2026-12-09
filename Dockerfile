FROM python:3.12-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends ffmpeg \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY bot.py downloader.py storage.py ./

ENV DB_PATH=/data/bot_usage.db
VOLUME ["/data"]

CMD ["python", "bot.py"]
