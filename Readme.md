# Telegram Social Media GIF Saver Bot

A Python Telegram bot built with `python-telegram-bot`, `yt-dlp`, and `ffmpeg` that downloads GIFs and short videos from public social media links (X/Twitter, TikTok, Instagram, Reddit, Facebook, Giphy, Tenor, etc.) and lets users save them as:

- **MP4 Animation** — audio-free H.264 `.mp4` sent via `send_animation` for crisp inline playback in Telegram.
- **True `.gif` File** — two-pass palette `.gif` sent via `send_document` so Telegram preserves the `.gif` file, with automatic FPS/resolution scaling to stay under Telegram's 50 MB bot upload limit.
- **Both** — sends both formats.
- **5-Use Paywall** — tracks usage per user in SQLite (`storage.py`) and prompts for a one-time Telegram invoice upgrade after 5 successful conversions.

## Local Setup

1. Install **Python 3.11+** and **`ffmpeg`** on your system.
2. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
3. Set your bot token from [@BotFather](https://www.google.com/search?q=https%3A%2F%2Ft.me%2FBotFather):
   ```bash
   export TELEGRAM_BOT_TOKEN="your_bot_token_here"
   ```
4. *(Optional)* Configure paywall & cookies:
   ```bash
   export FREE_USES_LIMIT=5
   export PAYMENT_CURRENCY="XTR"          # Telegram Stars (default, no provider token needed)
   export PAYWALL_PRICE=100               # 100 Stars (or smallest currency unit for fiat)
   export PAYMENT_PROVIDER_TOKEN=""       # Set Stripe/provider token if using fiat like USD
   export DB_PATH="bot_usage.db"
   export YT_DLP_COOKIES="/path/to/cookies.txt"
   ```
5. Run the bot:
   ```bash
   python bot.py
   ```

## Docker Setup

```bash
docker build -t tg-gif-bot .
docker run -d --name tg-gif-bot \
  -e TELEGRAM_BOT_TOKEN="your_bot_token_here" \
  -v tg_gif_data:/data \
  tg-gif-bot
```
