# OpenClaw Daily Reflection Kit

A practical, opinionated kit to make **OpenClaw "self-improve"** via a nightly loop:

1. **Backup** your OpenClaw workspace (`git add/commit/push`)
2. **Reflect** on what happened today
3. **Persist** distilled learnings into a structured memory system

This repo is **safe to open-source**: it uses placeholders instead of personal IDs and does **not** store any API keys.

---

## What you get

- `daily-reflection` skill (guide + workflow)
- `scripts/nightly_backup.sh` (full-workspace backup)
- Memory scaffold templates under `templates/` (index + layers)
- Example cron job pattern (run daily at 00:00)
- `install.sh` one-command installer

---

## How it works (the idea)

OpenClaw doesn’t magically get smarter by itself — it improves when you give it a **repeatable feedback loop**:

- **Record**: write important outcomes to `memory/YYYY-MM-DD.md`
- **Distill**: extract reusable lessons into `memory/lessons.md`
- **Index**: keep `MEMORY.md` short, only as an index
- **Automate**: run it every night so it happens even when you’re busy

The nightly job should always do:

1) **Backup first** (data is priceless)
2) **Reflect second** (turn mistakes into rules)

---

## Install (Route A — recommended)

On the machine where OpenClaw is already deployed:

```bash
cd /tmp \
  && git clone https://github.com/1776686596/openclaw-daily-reflection-kit.git \
  && cd openclaw-daily-reflection-kit \
  && sudo bash ./install.sh --workspace /root/.openclaw/workspace
```

Then restart gateway:

```bash
openclaw gateway restart
```

---

## Configure

### 1) Replace placeholders

Search and replace placeholders like:

- `<YOUR_FEISHU_OPEN_ID>`

### 2) GitHub auth (SSH recommended)

Make sure the machine running OpenClaw can push to GitHub with SSH.

### 3) Nightly backup

Run once to verify:

```bash
/root/.openclaw/workspace/scripts/nightly_backup.sh
```

### 4) Nightly reflection cron (OpenClaw)

Example (adjust channel/to):

```bash
openclaw cron add \
  --name daily-reflection \
  --cron "0 0 * * *" --tz "Asia/Shanghai" \
  --session isolated --agent main \
  --message "每日复盘" \
  --announce --channel feishu --to "<YOUR_FEISHU_OPEN_ID>" \
  --timeout-seconds 5400
```

---

## Notes on privacy

- Do **NOT** commit API keys / tokens / private keys into this repo.
- Use a **private** repo for full backups.

---

## Roadmap (help wanted)

- A true interactive installer (agent asks: which channel? which destination? enable cron?)
- Multi-channel delivery presets (Telegram/Feishu/Discord)
- More templates (projects/infra/lessons)

PRs welcome.
