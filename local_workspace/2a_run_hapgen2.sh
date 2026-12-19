#!/bin/bash

set -euo pipefail

# Variables to be updated per simulation
Nsim=10000
num=19
b=37
DL=14499614

# Input file paths
Hap="./input/1000G/1000G_chr19_block${b}_${pop}_ref.hap"
Map="./input/1000G/genetic_map_chr${num}_combined_b37.txt"

echo "Pop: $pop, Batch: $end"
echo "Effective population size: $NE"

# Determine simulation replicate range
start=$(( (end - 1) * 100 + 1 ))
finish=$(( end * 100 ))

for i in $(seq "$start" "$finish")
do

    # Determine round number
    n=$(( (i - 1) / 1000 + 1 ))

    # Output file path
    Output="./datasets/Hapgen$((Nsim/1000))K/${pop}/Round${n}/chr${num}.block${b}.${pop}.sim${i}"

    echo "Running simulation $i"

    # Check required input
    if [[ ! -f "${Output}.legend" ]]; then
        echo "ERROR: Missing legend file: ${Output}.legend"
        exit 1
    fi

    # Save a copy of the legend file
    cp "${Output}.legend" "${Output}.copy.legend"

    # Run HAPGEN2
    hapgen2 \
        -h "$Hap" \
        -m "$Map" \
        -l "${Output}.copy.legend" \
        -o "${Output}.gz" \
        -n "$Nsim" 0 \
        -dl "$DL" 1 1.0 1.0 \
        -Ne "$NE" \
        -no_gens_output

    # Remove unnecessary files
    rm -f "${Output}.cases."*
    rm -f "${Output}.controls.sample"

    echo "Completed simulation $i"

done

echo "Completed population=$pop batch=$end"

# rezip the haplotype file at the end
#if [ "$end" == "10000" ]; then gzip $Hap; fi

