# Calder H200 GPU HPL benchmarks — November 2026

Slurm submission scripts and HPL.dat configurations used for benchmarking
the University of Leeds Calder GPU partition.

Hardware: NVIDIA H200 NVL GPUs, eight per node.
Software: NVIDIA HPC Benchmarks 26.02.04, CUDA 13.3, OpenMPI 5.0.10.

## Best successful results

| GPUs | Nodes | Matrix N | NB | P x Q | Performance | Job ID |
|------|-------|----------|----|-------|-------------|--------|
| 8 | 1 | 359424 | 1536 | 2 x 4 | 362.9 TFLOP/s | 896482 |
| 16 | 2 | 468480 | 1536 | 2 x 8 | 654.5 TFLOP/s | 896517 |

Both results passed HPL numerical validation.

## Experiments

- Single-node HPL tuning: matrix size, block size, process grid and NUMA affinity.
- Two-node HPL scaling using 16 GPUs.
- NVSHMEM diagnostics, including two-GPU and four-GPU microbenchmarks.

## Known issue

Some HPL and standalone NVSHMEM tests hang when NVSHMEM is enabled.
Successful eight- and sixteen-GPU HPL runs used HPL_USE_NVSHMEM=0.

Further NVSHMEM diagnostic tests were submitted on 27 November 2026.

## Reproducibility

Each run directory preserves its Slurm submission script and, where
applicable, its HPL.dat configuration. Scripts use Calder-specific
module names, resource requests and scratch paths.

Benchmark binaries and Slurm output logs are not included.
