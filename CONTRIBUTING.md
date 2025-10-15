# Contributing to Local Agent 0.1

First off, thank you for considering contributing to Local Agent! 🎉

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [How Can I Contribute?](#how-can-i-contribute)
- [Development Setup](#development-setup)
- [Pull Request Process](#pull-request-process)
- [Coding Standards](#coding-standards)
- [Testing](#testing)
- [Documentation](#documentation)

## Code of Conduct

This project and everyone participating in it is governed by our commitment to fostering an open and welcoming environment. Please be respectful and constructive in all interactions.

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check existing issues as you might find that you don't need to create one. When you are creating a bug report, please include as many details as possible using our bug report template.

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion, please use our feature request template and include:

- A clear and descriptive title
- A detailed description of the proposed feature
- Examples of how the feature would be used
- Any potential drawbacks or considerations

### Your First Code Contribution

Unsure where to begin? Look for issues labeled:
- `good first issue` - Simple issues perfect for newcomers
- `help wanted` - Issues that need assistance
- `documentation` - Documentation improvements

### Pull Requests

1. Fork the repository
2. Create a new branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Test your changes thoroughly
5. Commit your changes (`git commit -m 'Add some amazing feature'`)
6. Push to the branch (`git push origin feature/amazing-feature`)
7. Open a Pull Request

## Development Setup

### Prerequisites

- Python 3.8 or higher
- Git
- Ollama installed and running
- An Ollama model downloaded (e.g., `ollama pull qwen2.5-coder:7b`)

### Setup Steps

1. **Clone your fork**
   ```bash
   git clone git@github.com:your-username/local-agent-0.1.git
   cd local-agent-0.1
   ```

2. **Create a virtual environment (recommended)**
   ```bash
   python -m venv venv
   
   # On Windows
   .\venv\Scripts\activate
   
   # On macOS/Linux
   source venv/bin/activate
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Start Ollama**
   ```bash
   ollama serve
   ```

5. **Test the setup**
   ```bash
   cd open-interpreter
   python launch.py
   ```

## Pull Request Process

1. **Update Documentation**: Ensure any new features or changes are documented
2. **Update README**: If you add dependencies or change setup steps, update the README
3. **Test Thoroughly**: Test your changes with multiple Ollama models if possible
4. **Follow Code Style**: Ensure your code follows Python best practices (PEP 8)
5. **Write Clear Commits**: Use descriptive commit messages
6. **Fill PR Template**: Complete the pull request template with all relevant information

### Commit Message Guidelines

- Use the present tense ("Add feature" not "Added feature")
- Use the imperative mood ("Move cursor to..." not "Moves cursor to...")
- Limit the first line to 72 characters or less
- Reference issues and pull requests liberally after the first line

Examples:
```
Add support for llama3.2 model
Fix file organization bug for Windows paths
Update documentation for Ollama setup
Refactor launch script for better error handling
```

## Coding Standards

### Python Style Guide

- Follow PEP 8 guidelines
- Use meaningful variable and function names
- Add docstrings to functions and classes
- Keep functions focused and small
- Use type hints where appropriate

### Example

```python
def organize_files_by_type(directory: str, file_types: list[str]) -> dict:
    """
    Organize files in a directory by their file types.
    
    Args:
        directory: Path to the directory to organize
        file_types: List of file extensions to organize
        
    Returns:
        Dictionary mapping file types to list of files
        
    Raises:
        ValueError: If directory doesn't exist
    """
    # Implementation here
    pass
```

### File Organization

- Keep related code together
- One class/major function per file when appropriate
- Use clear folder structure
- Add `__init__.py` files for Python packages

## Testing

### Manual Testing

Before submitting a PR, please test:

1. **Basic Functionality**
   - Launch script works
   - Ollama connection succeeds
   - File organization commands work

2. **Different Scenarios**
   - Test with different Ollama models
   - Test on different operating systems (if possible)
   - Test with various file types and sizes

3. **Error Handling**
   - Test with Ollama not running
   - Test with invalid file paths
   - Test with permission issues

### Test Checklist

- [ ] Tested with qwen2.5-coder:7b
- [ ] Tested with another model (optional)
- [ ] Tested on Windows / macOS / Linux
- [ ] Tested error scenarios
- [ ] No new warnings or errors
- [ ] Documentation reflects changes

## Documentation

### Code Documentation

- Add docstrings to all public functions and classes
- Include examples in docstrings when helpful
- Document complex logic with inline comments
- Keep comments up-to-date with code changes

### User Documentation

When adding features, update:

- `README.md` - Main documentation
- `QUICK_START.md` - If it affects quick start
- `OLLAMA_SETUP.md` - If it affects Ollama setup
- Example scripts - If it changes usage patterns

### Documentation Style

- Use clear, concise language
- Include code examples
- Add screenshots when helpful
- Test all examples to ensure they work

## Project Structure

```
local-agent-0.1/
├── .github/              # GitHub templates and workflows
├── open-interpreter/     # Main project code
│   ├── launch.py        # Smart launcher
│   ├── organize_computer.py  # Main organizer script
│   ├── interpreter/     # Open Interpreter integration
│   └── docs/            # Documentation
├── README.md            # Main documentation
├── CONTRIBUTING.md      # This file
└── requirements.txt     # Python dependencies
```

## Recognition

Contributors will be recognized in:
- The project README
- Release notes
- GitHub contributors page

## Questions?

- Open an issue with the `question` label
- Start a discussion on GitHub Discussions
- Check existing documentation

## License

By contributing, you agree that your contributions will be licensed under the same license as the project (AGPL-3.0, inherited from Open Interpreter).

---

**Thank you for contributing to Local Agent! 🚀**
