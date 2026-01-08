#!/bin/bash

# PDM wrapper script that downloads PDM to a local directory and forwards commands

set -e

# Configuration
PDM_DIR="${PWD}/.pdm"
PDM_VERSION="2.26.3"  # Update to desired version
PDM_BIN="${PDM_DIR}/bin/pdm"

# Ensure PDM is installed
ensure_pdm() {
    if ! command -v pdm &> /dev/null && [ ! -f "${PDM_BIN}" ]; then
        echo "PDM not found. Installing PDM ${PDM_VERSION} locally..." >&2
        echo "Downloading PDM ${PDM_VERSION}..." >&2
        
        # Download and install PDM using the recommended method
        curl -sSL https://pdm-project.org/install-pdm.py | python3 - --path "${PDM_DIR}" --version "${PDM_VERSION}"
        
        echo "PDM ${PDM_VERSION} installed successfully."
    fi
}

# Main logic
ensure_pdm

# Forward all arguments to PDM
exec "${PDM_BIN}" "$@"