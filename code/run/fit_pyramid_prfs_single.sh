#!/bin/bash
#SBATCH --partition=gpu              # or 'cpu' if you won't use a GPU
#SBATCH --gres=gpu:1                 # request a GPU (or set to 0 and switch partition)
#SBATCH --mem=24G
#SBATCH --cpus-per-task=4
#SBATCH --time=8-00:00:00
#SBATCH --output=./sbatch_output/output-%A.out

set -euo pipefail

# Folders
mkdir -p ./sbatch_output
ROOT=/content/drive/MyDrive/V2_drift/
LOG_FILE="${ROOT}trainval_log.txt"

# Env
which python3 && python3 --version
pip install -q numpy pyrtools
export PYTHONPATH="${ROOT}texturemodel/:${ROOT}texturemodel/code/:${ROOT}texturemodel/code/utils:$PYTHONPATH"
cd "${ROOT}texturemodel/code/model_fitting"

echo "Logging to: $LOG_FILE"
echo "========== START RUN: $(date) ==========" >> "$LOG_FILE"

for train_sess in {0..29}; do
  echo "=== TRAINING on session ${train_sess+1} ==="
  echo "[TRAIN ${train_sess+1} START] $(date)" >> "$LOG_FILE"
  train_start=$(date +%s)

  python3 fit_model.py \
    --subject 1 \
    --ridge 0 \
    --debug 0 \
    --single_sess $train_sess \
    --whole_session_split 1 \
    --sample_batch_size 1000 --voxel_batch_size 1000 --zscore_features 1 \
    --use_precomputed_prfs 1 --prfs_model_name v2_custom --which_prf_grid 5 \
    --from_scratch 1 --overwrite_sem_disc 1 \
    --do_tuning 0 --do_sem_disc 0 --do_pyr_varpart 0 \
    --fitting_type texture_pyramid --n_ori_pyr 4 --n_sf_pyr 4 \
    --group_all_hl_feats 1 --pyr_pca_type pcaHL --set_lambda_per_group 0 --shuffle_data 0 \
    --bootstrap_data 0 --pca_pct_var 40 --ridge 0 \
    --do_val 0 \
    --from_scratch 1 \
    2>&1 | tee -a "$LOG_FILE"

  train_end=$(date +%s)
  echo "[TRAIN ${train_sess+1} END] $(date) | Elapsed: $((train_end - train_start))s" >> "$LOG_FILE"

  done