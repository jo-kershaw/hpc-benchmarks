#!/bin/bash
#SBATCH --job-name=hpl-h200-8gpu
#SBATCH --partition=calder-gpu-hopper
#SBATCH --gres=gpu:nvidia_h200:8
#SBATCH --nodes=2
#SBATCH --ntasks=16
#SBATCH --ntasks-per-node=8
#SBATCH --time=00:30:00
#SBATCH --output=slurm-%j.out

set -euo pipefail

module load calder/hopper cuda/13.3.0 openmpi/5.0.10

NVIDIA_HPL="/scratch-calder/users/$USER/hpl-benchmark/Calder/GPU/software/nvidia_hpc_benchmarks_openmpi-linux-x86_64-26.02.04-archive"

echo "Job: $SLURM_JOB_ID"
echo "Node: $SLURM_JOB_NODELIST"
nvidia-smi -L

export HPL_CUSOLVER_MP_TESTS=0
export HPL_USE_NVSHMEM=0
export HPL_FCT_COMM_POLICY=1
export NCCL_DEBUG=INFO
srun -N 2 --ntasks-per-node=8 --mpi=pmix --cpu-bind=none \
    "$NVIDIA_HPL/cuda13/hpl.sh" \
    --dat "$PWD/HPL.dat"
