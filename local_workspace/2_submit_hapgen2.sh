
#!/bin/bash

set -euo pipefail

IMAGE="hapgen2:v.1.0"

pop_list=(AFR EAS NFE SAS)
NE_list=(17469 14269 11418 14269)

# Project directory
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Create output directory
mkdir -p "$PROJECT_DIR/output"

# Run all populations and batches
for i in "${!pop_list[@]}"; do

    pop="${pop_list[$i]}"
    NE="${NE_list[$i]}"

    echo "======================================"
    echo "Population: $pop"
    echo "Effective population size: $NE"
    echo "======================================"

    for end in $(seq 1 100); do

        echo "Running population=$pop batch=$end"

        docker run --rm \
            -v "$(pwd):/work" \
            -w /work \
            --platform linux/amd64 \
            -e pop="$pop" \
            -e NE="$NE" \
            -e end="$end" \
            -v "$PROJECT_DIR:/work" \
            -w /work \
            "$IMAGE" \
            bash -c './2a_run_hapgen2.sh'

    done

done

echo "All simulations completed!"
