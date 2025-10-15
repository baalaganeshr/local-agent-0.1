#!/usr/bin/env python3
"""
Simple launcher for Open Interpreter with your Ollama setup
"""

import subprocess
import sys
import time
import requests

def check_ollama():
    """Check if Ollama is running"""
    try:
        response = requests.get("http://localhost:11434/api/tags", timeout=2)
        return response.status_code == 200
    except:
        return False

def main():
    print("🚀 Starting Open Interpreter with Ollama...")
    print("=" * 60)
    
    # Check if Ollama is running
    if not check_ollama():
        print("⚠️  Ollama is not running. Starting it now...")
        if sys.platform == "win32":
            subprocess.Popen(["ollama", "serve"], 
                           creationflags=subprocess.CREATE_NO_WINDOW)
        else:
            subprocess.Popen(["ollama", "serve"], 
                           stdout=subprocess.DEVNULL, 
                           stderr=subprocess.DEVNULL)
        
        # Wait for Ollama to start
        print("⏳ Waiting for Ollama to start...")
        for i in range(10):
            time.sleep(1)
            if check_ollama():
                print("✅ Ollama is running!")
                break
        else:
            print("❌ Failed to start Ollama. Please start it manually with 'ollama serve'")
            return
    else:
        print("✅ Ollama is already running!")
    
    print("\n📋 Available models:")
    subprocess.run(["ollama", "list"])
    
    print("\n" + "=" * 60)
    print("🎯 You can now organize your computer!")
    print("=" * 60)
    
    # Run Open Interpreter
    print("\n🤖 Starting Open Interpreter with qwen2.5-coder:7b...")
    subprocess.run([
        "interpreter",
        "--api_base", "http://localhost:11434/v1",
        "--model", "ollama/qwen2.5-coder:7b"
    ])

if __name__ == "__main__":
    main()
