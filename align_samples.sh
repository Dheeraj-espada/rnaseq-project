#!/bin/bash

# 1. Define the list of samples we want to process
# (We exclude SRR11412215 since you are running that one manually right now)
samples="SRR11412219 SRR11412239 SRR11412243"

# 2. Loop through each sample ID
for id in $samples
do
    echo "======================================================"
    echo "Starting alignment for sample: $id"
    echo "======================================================"

    # Run HISAT2 and pipe the output directly to Samtools Sort
    # -p 4: Use 4 threads
    # -x: Path to your local index
    # -U: The input file (Single-End trimmed reads)
    # -o: The output BAM file
    
    hisat2 -p 4 \
    -x hisat2_index/grch38_genome \
    -U ${id}_trimmed.fastq.gz \
    | samtools sort -o hisat2_results/${id}_sorted.bam

    # Print a success message so we track progress
    echo "Successfully created hisat2_results/${id}_sorted.bam"
done

echo "All samples processed! 🚀"
