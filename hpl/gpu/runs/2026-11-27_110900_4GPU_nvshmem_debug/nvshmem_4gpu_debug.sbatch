#!/bin/bash
#SBATCH --job-name=nvshmem-4gpu-debug
#SBATCH --partition=calder-gpu-hopper
#SBATCH --gres=gpu:nvidia_h200:4
#SBATCH --nodes=1
#SBATCH --ntasks=4
#SBATCH --cpus-per-task=16
#SBATCH --mem=772G
#SBATCH --time=00:02:00
#SBATCH --output=slurm-%j.out

set -euo pipefail

module load calder/hopper cuda/13.3.0 openmpi/5.0.10
export NVSHMEM_DEBUG=INFO
export NVSHMEM_INFO=1

BENCH="/scratch-calder/users/$USER/hpl-benchmark/Calder/GPU/software/nvidia_hpc_benchmarks_openmpi-linux-x86_64-26.02.04-archive/cuda13/microbenchmarks"

srun --mpi=pmix --cpu-bind=none \
    "$BENCH/nvshmem_host_tests.sh" \
    --op alltoall \
    --test-params "-s 1024 -e 1048576" \
    --gpu-affinity 0:1:2:3
