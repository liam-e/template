# Project Template

This is a lean, fast, and standardized project template designed for local AI development and production-ready Python projects. It follows the principle of "minimal abstraction" and prioritizes clarity and speed.

## 🏗 Project Structure

- `src/`: Core application logic. Keep this directory clean and focused.
- `tests/`: Unit and integration tests. Mirror the `src/` structure for easy discovery.
- `docs/`: Project documentation (Sphinx, MkDocs, or plain Markdown).
- `Makefile`: The primary interface for standard developer tasks.

## 🚀 Quickstart (For Humans)

1. **Clone the repo and enter the directory:**
   ```bash
   git clone <repo_url>
   cd <repo_name>
   ```
2. **Set up the virtual environment:**
   ```bash
   make install
   ```
3. **Run the application:**
   ```bash
   python -m src.main
   ```
4. **Run tests:**
   ```bash
   make test
   ```

## 🤖 AI Agent Instructions (OpenCode / Gemma 4)

When working on this project as an AI agent, follow these principles:

1. **No Unnecessary Abstractions:** Do not create interfaces for single implementations. Do not use dependency injection unless strictly required by complexity.
2. **Prefer Functions:** Do not create a class if a function will suffice.
3. **Context Awareness:** Always check `src/` for existing logic before creating new modules.
4. **Test-Driven Development:** For any new feature in `src/`, create a corresponding test in `tests/` and run `make test` to verify.
5. **Linting:** Ensure code follows standard formatting by running `make lint`.

## 🛠 Development Workflow

### Adding a New Module
1. Create a new file in `src/` (e.g., `src/module_name.py`).
2. Add a corresponding test in `tests/test_module_name.py`.
3. Update `src/__init__.py` if you need to expose the module.

### Adding Dependencies
1. Add the package to the `dependencies` list in `pyproject.toml`.
2. Run `make install` to update the environment.

### Cleaning Up
```bash
make clean
```
