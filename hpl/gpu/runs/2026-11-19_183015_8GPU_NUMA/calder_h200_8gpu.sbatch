#!/bin/bash
#SBATCH --job-name=hpl-h200-8gpu
#SBATCH --partition=calder-gpu-hopper
#SBATCH --gres=gpu:nvidia_h200:8
#SBATCH --nodes=1
#SBATCH --ntasks=8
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
srun --mpi=pmix --cpu-bind=none \
    "$NVIDIA_HPL/cuda13/hpl.sh" \
    --dat "$PWD/HPL.dat" \
    --no-multinode --gpu-affinity 0:1:2:3:4:5:6:7 --cpu-affinity 0-15:16-31:32-47:48-63:64-79:80-95:96-111:112-127 --mem-affinity 0:0:0:0:1:1:1:1
