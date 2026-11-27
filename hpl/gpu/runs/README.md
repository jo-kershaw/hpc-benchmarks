# Calder H200 GPU HPL benchmarks — November 2026

Slurm submission scripts and HPL.dat configurations used for benchmarking
the University 
Hardware: NVIDIA H200 NVL GPUs, eight per node.
Software: NVIDIA HPC Benchmarks 26.02.04, CUDA 13.3, OpenMPI 5.0.10.

## Tests carried out

- **GPU scaling:** HPL tests using 1, 2, 4, 8 and 16 GPUs, including single-node and multi-node runs.

- **Performance tuning:** Investigated matrix size (N), block size (NB), MPI process grids (P × Q) and NUMA affinity.

- **GPU communication:** Tested NVSHMEM-enabled and disabled HPL configurations, alongside standalone NVSHMEM microbenchmarks.

The dated directories preserve the configurations used for individual experiments.

## Known issue

HPL hangs with NVSHMEM enabled on eight GPUs. Standalone NVSHMEM tests succeed with two GPUs but hang with four GPUs.

Eight- and sixteen-GPU HPL benchmarks run successfully with HPL_USE_NVSHMEM=0.

The cause of the NVSHMEM issue is under investigation.
