# Quick Start Guide: Using Open Interpreter with Ollama

## Prerequisites
1. **Ollama** installed and running (download from https://ollama.ai)
2. **Open Interpreter** installed: `pip install open-interpreter`
3. An Ollama model downloaded (e.g., `ollama pull llama3.2`)

## Method 1: Quick Terminal Command

### For Ollama (Recommended)
```bash
# Make sure Ollama is running first
# Then run this command:
interpreter --api_base "http://localhost:11434/v1" --model "ollama/llama3.2"
```

### Available Ollama Models
- `ollama/llama3.2` (Recommended - fast and efficient)
- `ollama/llama3.1`
- `ollama/mistral`
- `ollama/codellama`
- `ollama/phi3`

## Method 2: Using the Python Script

Run the script I created:
```bash
python organize_computer.py
```

## Method 3: Custom Python Code

```python
from interpreter import interpreter

# Configure for Ollama
interpreter.offline = True
interpreter.llm.model = "ollama/llama3.2"
interpreter.llm.api_base = "http://localhost:11434"
interpreter.llm.context_window = 4000
interpreter.llm.max_tokens = 2000

# Start chatting
interpreter.chat()
```

## Common Organization Tasks

Once connected, you can ask things like:

- "Show me the largest files in my Downloads folder"
- "Organize my Desktop files by type"
- "Find and list all duplicate files in my Documents folder"
- "Create a folder structure for my projects"
- "Find all images larger than 5MB"
- "Clean up my temp files"
- "Show me disk space usage"

## Troubleshooting

### Ollama not responding?
```bash
# Check if Ollama is running:
curl http://localhost:11434/api/tags

# If not, start Ollama:
ollama serve
```

### Model not found?
```bash
# Pull a model first:
ollama pull llama3.2
```

### Check available models:
```bash
ollama list
```

## Tips for Better Performance

1. **Use smaller models** for faster responses (llama3.2, phi3)
2. **Reduce context window** if running out of memory
3. **Approve code carefully** before execution
4. **Start with simple tasks** to test the connection

## Example Session

```
You: Show me the 10 largest files in my Downloads folder
AI: [Writes and runs code to find largest files]

You: Move all PDF files from Downloads to a new Documents/PDFs folder
AI: [Writes and runs code to organize PDFs]
```

Enjoy organizing your computer! 🎉
