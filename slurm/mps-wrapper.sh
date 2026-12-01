#!/bin/bash

if [[ $SLURM_LOCALID = 0 ]]; then nvidia-cuda-mps-control -d; fi
sleep 5
"$@"
if [[ $SLURM_LOCALID = 0 ]]; then echo quit | nvidia-cuda-mps-control; fi
