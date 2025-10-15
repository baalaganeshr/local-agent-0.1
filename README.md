# Local Agent 0.1 🤖

A local AI agent powered by Ollama and Open Interpreter to help organize and manage your computer files intelligently.

## 🌟 Features

- **Local AI Model**: Uses Ollama (completely offline, privacy-focused)
- **File Organization**: Automatically organize files by type, date, or custom criteria
- **Disk Analysis**: Analyze disk space usage and find large files
- **Smart Cleanup**: Find duplicates, temporary files, and unused data
- **Safe Execution**: Review and approve all code before execution
- **Customizable**: Easily extend with custom organization rules

## 🚀 Quick Start

### Prerequisites

1. **Python 3.8+** installed
2. **Ollama** installed ([Download here](https://ollama.ai))
3. **Git** for cloning the repository

### Installation

1. **Clone the repository**
   ```bash
   git clone git@github.com:baalaganeshr/local-agent-0.1.git
   cd local-agent-0.1
   ```

2. **Install Open Interpreter**
   ```bash
   pip install open-interpreter
   ```

3. **Install and start Ollama**
   ```bash
   # Download a model (choose one)
   ollama pull llama3.2
   ollama pull qwen2.5-coder:7b
   ollama pull mistral
   
   # Start Ollama server
   ollama serve
   ```

### Usage

#### Method 1: Quick Launch (Recommended)
```bash
cd open-interpreter
python launch.py
```

#### Method 2: Direct Python Script
```bash
cd open-interpreter
python organize_computer.py
```

#### Method 3: Command Line
```bash
interpreter --api_base "http://localhost:11434/v1" --model "ollama/qwen2.5-coder:7b"
```

## 📁 Project Structure

```
local-agent-0.1/
├── open-interpreter/           # Main project files
│   ├── launch.py              # Smart launcher script
│   ├── organize_computer.py   # Pre-configured organizer
│   ├── start_ollama.ps1       # PowerShell setup script
│   ├── start_ollama.bat       # Windows batch script
│   ├── QUICK_START.md         # Quick reference guide
│   ├── OLLAMA_SETUP.md        # Detailed setup instructions
│   └── YOUR_SETUP_COMPLETE.md # Setup completion guide
└── README.md                  # This file
```

## 💡 What Can It Do?

### File Organization
- "Organize my Downloads folder by file type"
- "Move all PDFs from Desktop to Documents/PDFs"
- "Create a folder structure for my projects"
- "Organize my photos by year and month"

### Cleanup Tasks
- "Find and list duplicate files in my Documents"
- "Show me files larger than 100MB in Downloads"
- "Find all temporary files older than 30 days"
- "Clean up my Desktop - suggest organization"

### Analysis
- "Show me disk space usage by folder"
- "What are the 20 largest files on my C: drive?"
- "Analyze my Documents folder structure"
- "Find all old files I haven't used in 6 months"

### Search & Find
- "Find all images in my user folder"
- "List all .exe files in Downloads"
- "Find videos larger than 500MB"
- "Search for files containing 'budget' in the name"

## 🛠️ Configuration

### Change the Model

Edit `organize_computer.py`:
```python
interpreter.llm.model = "ollama/your-model-name"
```

### Adjust Performance

```python
interpreter.llm.context_window = 4000  # Reduce for less memory usage
interpreter.llm.max_tokens = 2000      # Reduce for faster responses
interpreter.llm.temperature = 0.7      # 0.0-1.0, lower = more deterministic
```

## ⚙️ Supported Models

- **qwen2.5-coder:7b** ✅ (Recommended - best for coding tasks)
- **llama3.2** ✅ (Fast and efficient)
- **llama3.1** ✅ (More capable)
- **mistral** ✅ (Good balance)
- **codellama** ✅ (Code-focused)
- **phi3** ✅ (Lightweight)

## ⚠️ Safety

- **Always review code** before approving execution
- **Start with simple tasks** to test functionality
- **Backup important files** before bulk operations
- **Read what it's doing** - the agent shows you all code
- **You can reject** - Say "no" if you don't like the approach

## 📚 Documentation

- [Quick Start Guide](open-interpreter/QUICK_START.md) - Get started in 5 minutes
- [Ollama Setup](open-interpreter/OLLAMA_SETUP.md) - Detailed Ollama configuration
- [Setup Complete](open-interpreter/YOUR_SETUP_COMPLETE.md) - Post-installation guide

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Report bugs
- Suggest features
- Submit pull requests
- Improve documentation

## 📝 License

This project uses Open Interpreter which is licensed under the AGPL-3.0 license.

## 🆘 Troubleshooting

### Ollama not connecting?
```bash
# Check if Ollama is running
curl http://localhost:11434/api/tags

# Start Ollama if needed
ollama serve
```

### Model not found?
```bash
# List available models
ollama list

# Download a new model
ollama pull llama3.2
```

### Performance issues?
- Use a smaller model (llama3.2, phi3)
- Reduce context_window and max_tokens
- Close other applications to free up memory

## 🔗 Links

- [Open Interpreter](https://github.com/OpenInterpreter/open-interpreter)
- [Ollama](https://ollama.ai)
- [Ollama Models](https://ollama.ai/library)

## 📧 Contact

For questions or support, please open an issue on GitHub.

---

**Made with ❤️ using Open Interpreter and Ollama**
