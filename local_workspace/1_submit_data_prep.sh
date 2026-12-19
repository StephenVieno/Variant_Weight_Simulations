#!/bin/bash

set -e

# Windows R installation
RSCRIPT="/mnt/c/Program Files/R/R-4.6.2/bin/Rscript.exe"

# Loop through simulation replicates
for task_id in $(seq 100 100 40000); do

    # Calculate population and batch
    pop_index=$(( (task_id - 1) / 10000 ))
    end=$(( task_id - (10000 * pop_index) ))

    echo "Task ID = $task_id, Pop Index: $pop_index, Batch: $end"

    # Run R script using Windows R
    "$RSCRIPT" ./1c_subset_master_legend.R "$task_id"

done