# 🚀 Quick Start - Organize Your Computer with Ollama

## ⚡ Fastest Way to Start

### Option 1: PowerShell Script (Recommended)
```powershell
.\start_ollama.ps1
```

### Option 2: Direct Command
```powershell
# Make sure Ollama is running, then:
interpreter --api_base "http://localhost:11434/v1" --model "ollama/llama3.2"
```

### Option 3: Python Script
```powershell
python organize_computer.py
```

---

## 📋 Pre-Flight Checklist

- [ ] Ollama installed? → https://ollama.ai
- [ ] Model downloaded? → `ollama pull llama3.2`
- [ ] Ollama running? → `ollama serve`
- [ ] Open Interpreter installed? → `pip install open-interpreter`

---

## 💡 Organization Tasks You Can Do Right Away

### 🗂️ File Organization
```
"Organize my Downloads folder by file type"
"Move all PDFs from Desktop to Documents/PDFs"
"Create a folder structure for my projects"
```

### 🧹 Cleanup Tasks
```
"Find and list duplicate files in my Documents"
"Show me files larger than 100MB in Downloads"
"Find all temporary files older than 30 days"
"Clean up my Desktop - suggest organization"
```

### 📊 Analysis
```
"Show me disk space usage by folder"
"What are the 20 largest files on my C: drive?"
"Analyze my Documents folder structure"
"Find all old files I haven't used in 6 months"
```

### 🔍 Search & Find
```
"Find all images in my user folder"
"List all .exe files in Downloads"
"Find videos larger than 500MB"
"Search for files containing 'budget' in the name"
```

### 🎯 Smart Organization
```
"Organize my photos by year and month"
"Sort my documents into Work, Personal, and Finance folders"
"Find and organize all my code projects"
"Create a backup structure for important files"
```

---

## 🛠️ Troubleshooting

### Ollama won't start?
```powershell
# Check if it's already running
curl http://localhost:11434/api/tags

# Start it manually
ollama serve
```

### Need a different model?
```powershell
# See what you have
ollama list

# Download a new one
ollama pull mistral
ollama pull codellama
ollama pull phi3
```

### Connection error?
Make sure Ollama is using the default port 11434. If you changed it, update the `api_base` URL.

---

## 🎨 Example Complete Workflow

```
1. Start: .\start_ollama.ps1
2. Ask: "Show me the largest files in my Downloads folder"
3. Review the code before approving
4. Ask: "Move all PDFs to a new folder called PDFs-Archive"
5. Ask: "Create monthly folders for organizing receipts"
6. Done! ✨
```

---

## 📌 Important Notes

⚠️ **Always review code before approving execution!**
✅ Test with small tasks first
💾 Backup important files before bulk operations
🔒 Open Interpreter will ask for confirmation before running code

---

## 🆘 Need Help?

- Open Interpreter Docs: https://docs.openinterpreter.com
- Ollama Models: https://ollama.ai/library
- Issues? Check: https://github.com/OpenInterpreter/open-interpreter

---

**Ready to organize? Run one of the commands above and let's get started! 🎉**
