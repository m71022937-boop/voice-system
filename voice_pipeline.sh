#!/bin/bash
# Voice Pipeline for OpenClaw - ElevenLabs Free Tier
# Usage: ./voice_pipeline.sh "text to speak"

# Configuration
TTS_PROVIDER="elevenlabs"  # Using ElevenLabs Free
ELEVENLABS_API_KEY="${ELEVENLABS_API_KEY:-}"  # Set this!
VOICE_ID="${VOICE_ID:-21m00Tcm4TlvDq8ikWAM}"  # Default: Rachel (female, clear)

# Output directory
OUTPUT_DIR="/tmp/voice"
mkdir -p "$OUTPUT_DIR"

# ElevenLabs Free Tier: 10,000 chars/month

# Voice options (free tier):
# 21m00Tcm4TlvDq8ikWAM - Rachel (recommended)
# 2EiwA4K9k0cHQl9U9KkR - Bella
# CYw3KB5X1c5a2b5mOQdq - Adam
# AZnzlk1XvdvAeBt5H7lT - Josh

voice() {
    local text="$1"
    local output_file="$OUTPUT_DIR/tts_$(date +%s).mp3"
    
    if [ -z "$ELEVENLABS_API_KEY" ]; then
        echo "ERROR: ELEVENLABS_API_KEY not set!"
        echo "Get free API key: https://elevenlabs.io/app/settings/api"
        echo ""
        echo "To set temporarily:"
        echo 'export ELEVENLABS_API_KEY="your-api-key"'
        echo ""
        echo "To save permanently:"
        echo 'echo "export ELEVENLABS_API_KEY=\"your-api-key\"" >> ~/.bashrc && source ~/.bashrc'
        return 1
    fi
    
    # ElevenLabs API call
    curl -s -X POST "https://api.elevenlabs.io/v1/text-to-speech/$VOICE_ID" \
        -H "Authorization: Bearer $ELEVENLABS_API_KEY" \
        -H "Content-Type: application/json" \
        -d "{
            \"text\": \"$text\",
            \"model_id\": \"eleven_monolingual_v1\",
            \"voice_settings\": {
                \"stability\": 0.5,
                \"similarity_boost\": 0.5
            }
        }" > "$output_file"
    
    if [ -s "$output_file" ]; then
        # Check for error
        if grep -q "error" "$output_file" 2>/dev/null; then
            cat "$output_file"
            rm -f "$output_file"
            return 1
        fi
        
        echo "SUCCESS: $output_file"
        echo "Characters used: ${#text}"
    else
        echo "ERROR: Failed to generate audio"
        rm -f "$output_file"
        return 1
    fi
}

# Show help
if [ "$1" = "--help" ] || [ "$1" = "-h" ]; then
    echo "🎙️ Voice Pipeline - ElevenLabs Free"
    echo ""
    echo "Usage:"
    echo "  ./voice_pipeline.sh \"Hello, how are you?\""
    echo ""
    echo "Setup:"
    echo "  export ELEVENLABS_API_KEY=\"your-api-key\""
    echo ""
    echo "Free Tier: 10,000 characters/month"
    echo ""
    echo "Voice IDs:"
    echo "  21m00Tcm4TlvDq8ikWAM - Rachel (default)"
    echo "  2EiwA4K9k0cHQl9U9KkR - Bella"
    echo "  AZnzlk1XvdvAeBt5H7lT - Josh"
    echo ""
    echo "Get API key: https://elevenlabs.io/app/settings/api"
    exit 0
fi

# Run voice
if [ -n "$1" ]; then
    voice "$1"
else
    echo "Usage: ./voice_pipeline.sh \"text to speak\""
    echo "For help: ./voice_pipeline.sh --help"
fi
