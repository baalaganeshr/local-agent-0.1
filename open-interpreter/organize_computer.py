#!/usr/bin/env python3
"""
Script to connect Open Interpreter to local Ollama model and organize your computer.
"""

from interpreter import interpreter

# Configure Open Interpreter to use local Ollama
print("🔧 Configuring Open Interpreter to use Ollama...")

# Set up Ollama connection
interpreter.offline = True  # Disables online features
interpreter.llm.model = "ollama/qwen2.5-coder:7b"  # Using your Qwen coder model
interpreter.llm.api_base = "http://localhost:11434"  # Ollama default port
interpreter.llm.temperature = 0.7

# Optional: Adjust context window and tokens for better performance
interpreter.llm.context_window = 4000
interpreter.llm.max_tokens = 2000

print("✅ Connected to Ollama!")
print(f"📊 Model: {interpreter.llm.model}")
print(f"🌐 API Base: {interpreter.llm.api_base}")
print("\n" + "="*60)
print("🤖 Open Interpreter is ready to help organize your computer!")
print("="*60 + "\n")

# Start with a helpful organization prompt
initial_message = """
Hi! I'm ready to help you organize your computer. I can help you:

1. 📁 Clean up duplicate files
2. 📂 Organize files by type (documents, images, videos, etc.)
3. 🗑️ Find and remove large unused files
4. 📊 Analyze disk space usage
5. 🔍 Search for specific files
6. 📝 Create organized folder structures

What would you like me to help you with?
"""

print(initial_message)

# Start the interactive chat
interpreter.chat()
