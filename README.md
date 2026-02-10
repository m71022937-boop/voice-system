# Voice System for OpenClaw

Free voice interaction using ElevenLabs + Whisper

## 🎙️ Setup

### 1. Get ElevenLabs API Key (Free!)

1. Go to: **https://elevenlabs.io**
2. Sign up for **Free Account**
3. Get API Key: **https://elevenlabs.io/app/settings/api**

**Free Tier: 10,000 characters/month** (plenty for daily use)

### 2. Set API Key

```bash
# Temporary (current session)
export ELEVENLABS_API_KEY="your-api-key-here"

# Permanent
echo 'export ELEVENLABS_API_KEY="your-api-key-here"' >> ~/.bashrc
source ~/.bashrc
```

### 3. Test Voice

```bash
cd /root/.openclaw/workspace/voice-system
./voice_pipeline.sh "Hello, I am your AI assistant"
```

## 📁 Files

- `voice_pipeline.sh` - Main voice script
- `README.md` - This file

## 🎵 Voice Options

| Voice ID | Name | Style |
|----------|------|-------|
| 21m00Tcm4TlvDq8ikWAM | Rachel | Clear, female (default) |
| 2EiwA4K9k0cHQl9U9KkR | Bella | Warm, female |
| AZnzlk1XvdvAeBt5H7lT | Josh | Deep, male |

## 💰 Cost

| Part | Cost |
|------|------|
| Whisper (STT) | FREE (runs locally) |
| ElevenLabs Free | **10,000 chars/mo FREE** |
| ElevenLabs Paid | $5/mo for more |

## ✅ What's Installed

- **Whisper** - Speech-to-text (local, free)
- **ElevenLabs** - Text-to-speech (free tier)
- **ffmpeg** - Audio processing

## 📊 Usage Stats

Check your usage: **https://elevenlabs.io/app/usage**

---

**Total Monthly Cost: $0** (using free tier)
