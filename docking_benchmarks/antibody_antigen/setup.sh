#!/bin/bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/scripts/_common.sh"

# Download the antibody-antigen (AI models) dataset, converging to the pinned commit
clone_pinned https://github.com/haddocking/antibody-antigen-ai.git antibody-antigen-dataset "$ANTIBODY_ANTIGEN_AI_REF"

# Create the input list: antibody ensemble + unbound antigen + reference + restraints
ls $(pwd)/antibody-antigen-dataset/data/*/*.{pdb,tbl} | sort > antibody-antigen-input.txt
