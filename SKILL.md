# CLI-Anything: Generate CLI for Any Software

## Description

AI-powered CLI generator for any GUI software. When the user wants to control a GUI application via CLI (like GIMP, Blender, OBS, etc.), this skill guides the process of analyzing the software and generating a complete CLI harness.

**Important**: CLI-Anything is an AI coding agent plugin that GENERATES CLIs. It does not provide pre-built CLIs. The AI agent analyzes the target software's source code and creates a production-ready CLI package.

## When to Use

Activate this skill when:
- User wants to control a GUI application via command line
- User asks to "make X software agent-ready"
- User wants to automate a desktop application
- User mentions software like GIMP, Blender, OBS, LibreOffice, etc.

## Prerequisites

- Target software source code (local path or GitHub repo)
- Python 3.10+ environment
- pip or pipx for installing generated CLI

## Methodology Overview

CLI-Anything follows a 7-phase pipeline to generate CLIs:

| Phase | Description |
|-------|-------------|
| 0. Source Acquisition | Clone repo if GitHub URL provided |
| 1. Codebase Analysis | Analyze source, map GUI actions to APIs |
| 2. Architecture Design | Design command groups, state model, output formats |
| 3. Implementation | Build Click CLI with REPL, JSON output, undo/redo |
| 4. Test Planning | Create comprehensive test plan |
| 5. Test Implementation | Write unit and E2E tests |
| 6. Documentation | Document test results and coverage |
| 7. Publishing | Create setup.py, install to PATH |

## Workflow

### Step 1: Identify Target Software

Ask the user for:
- **Local path**: `/home/user/gimp`, `./blender`
- **GitHub URL**: `https://github.com/GNOME/gimp`, `github.com/blender/blender`

> **Note**: Software names alone (e.g., "gimp") are NOT accepted. You must have the actual source code.

### Step 2: Analyze the Software

If the source code is available, analyze:

```bash
# Check directory structure
ls -la <software-path>

# Look for existing CLI/API interfaces
find <software-path> -name "*.py" | xargs grep -l "argparse\|click\|CLI"

# Identify main entry points
find <software-path> -name "main.py" -o -name "__main__.py"
```

### Step 3: Design the CLI

Based on the analysis, design:

1. **Command Groups**: Map application domains to CLI groups
   - Example for GIMP: `project`, `layer`, `filter`, `export`
   
2. **State Model**: How to manage project state
   - Project files, session state, undo/redo
   
3. **Output Formats**: 
   - Human-readable (default)
   - JSON for agent consumption (`--json` flag)

### Step 4: Implement the CLI

Create the directory structure:

```
<software-name>/
└── agent-harness/
    ├── <SOFTWARE>.md          # Software-specific SOP
    ├── setup.py               # PyPI package config
    └── cli_anything/          # Namespace package
        └── <software>/        # Sub-package
            ├── README.md
            ├── <software>_cli.py  # Main CLI entry
            ├── core/              # Core modules
            │   ├── project.py
            │   ├── session.py
            │   └── export.py
            ├── utils/             # Utilities
            └── tests/
                ├── test_core.py
                └── test_full_e2e.py
```

### Step 5: Test and Install

```bash
# Run tests
cd <software>/agent-harness
pytest -v

# Install to PATH
pip install -e .

# Verify installation
which cli-anything-<software>
cli-anything-<software> --help
```

## Generated CLI Features

All generated CLIs include:

| Feature | Description |
|---------|-------------|
| **Structured Output** | `--json` flag for machine-readable output |
| **REPL Mode** | Interactive mode for complex workflows |
| **State Management** | Undo/redo support |
| **Auto-documentation** | `--help` for every command |
| **Error Handling** | Consistent error codes and messages |

## Example Usage

After generating a CLI for GIMP:

```bash
# Create a new project
cli-anything-gimp project new --width 1920 --height 1080 -o poster.json

# Add a layer (JSON output for agents)
cli-anything-gimp --json layer add -n "Background" --type solid --color "#1a1a2e"

# Apply a filter
cli-anything-gimp filter apply blur --radius 5

# Export the result
cli-anything-gimp export output.png --format png

# Interactive REPL mode
cli-anything-gimp
```

## Supported Software Examples

| Category | Examples |
|----------|----------|
| Image Editing | GIMP, Inkscape, Krita |
| 3D/Video | Blender, OBS Studio, Kdenlive, Shotcut |
| Office | LibreOffice, draw.io |
| Audio | Audacity |
| AI/ML | Stable Diffusion WebUI, ComfyUI, InvokeAI |

## Tips

1. **Start with GitHub repos** - Easier to analyze than local installs
2. **Focus on core features first** - Don't try to cover everything
3. **Use --json for automation** - Essential for agent consumption
4. **Test incrementally** - Run tests after each phase
5. **Refine iteratively** - Generate basic CLI first, then expand

## References

- **HARNESS.md**: Detailed methodology specification (see `references/HARNESS.md`)
- **GitHub**: https://github.com/HKUDS/CLI-Anything
- **Paper**: "CLI-Anything: Making All Software Agent-Native" (HKUDS)