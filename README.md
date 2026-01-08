
# Project Skeleton

A modern C++ project template featuring integrated build and dependency management.

## Features

- **PDM** - Python dependency management for development tools
- **CMake** - Cross-platform build system configuration
- **Conan 2** - C++ package manager for library dependencies
- **GitHub CI** - Automated testing and build workflows

## Getting Started

### Prerequisites

- Python 3.12+

### Installation

```bash
# Install Python dependencies
./pdm.sh install
```

## Project Structure

```
.
├── CMakeLists.txt          # CMake configuration
├── conanfile.py            # Conan dependencies
├── pyproject.toml          # PDM configuration
├── .github/workflows/       # CI/CD pipelines
├── src/                     # Source code
├── include/                 # Headers
└── tests/                   # Unit tests
```

## CI/CD

GitHub Actions automatically runs on push and pull requests:
- Code build validation
- Unit test execution
- Code quality checks

See `.github/workflows/` for workflow details.

## License

MIT
