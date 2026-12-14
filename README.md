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

## 🤖 AI Agent Instructions

When working on this project as an AI agent, **strictly follow `AGENTS.md`**.

### Key Commands
- **Setup:** `make dev-install`
- **Test:** `make test`
- **Lint & Format:** `make lint && make format`
- **Type Check:** `make type-check`

### Workflow
1. **Read `AGENTS.md`** before making any changes.
2. **Check `src/`** for existing logic.
3. **Create tests** in `tests/` for every new feature.
4. **Run `make test`**, `make lint`, and `make type-check` frequently.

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
