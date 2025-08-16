require 'discordrb'
require 'net/http'
require 'json'
require 'uri'
require 'dotenv/load'

# Configuration
OPENAI_API_KEY = ENV['OPENAI_API_KEY']
DISCORD_TOKEN = ENV['DISCORD_BOT_TOKEN']
CHANNEL_ID = ENV['DISCORD_CHANNEL_ID']
MODEL = ENV['OPENAI_MODEL']
OPENAI_BASE_URI = 'https://api.openai.com/v1'
DISCORD_BASE_URI = 'https://discord.com/api/v10'

# Ensure keys are set
raise "Missing DISCORD_BOT_TOKEN" unless DISCORD_TOKEN
raise "Missing OPENAI_API_KEY" unless OPENAI_API_KEY
raise "Missing DISCORD_CHANNEL_ID" unless CHANNEL_ID

