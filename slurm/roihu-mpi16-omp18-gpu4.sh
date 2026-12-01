#!/bin/bash
#SBATCH --account=project_2001659
#SBATCH --partition=gpumedium
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=16
#SBATCH --cpus-per-task=18
#SBATCH --gres=gpu:gh200:4
#SBATCH --time=15
#SBATCH --output=logs/slurm-%x-%j.out

export OMP_NUM_THREADS=18

SRUN_OPTS="./slurm/mps-wrapper.sh"

cd $SLURM_SUBMIT_DIR
source slurm/common.sh
