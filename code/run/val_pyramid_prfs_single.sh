#!/bin/bash
#SBATCH --partition=gpu
#SBATCH --gres=gpu:0
#SBATCH --mem=24G
#SBATCH --cpus-per-task=4
#SBATCH --time=8-00:00:00
#SBATCH --output=./sbatch_output/output-%A.out

# environment
which python3 && python3 --version
pip install numpy pyrtools

ROOT=/content/drive/MyDrive/V2_drift/
export PYTHONPATH=${ROOT}texturemodel/:${ROOT}texturemodel/code/:${ROOT}texturemodel/code/utils:$PYTHONPATH
cd ${ROOT}texturemodel/code/model_fitting

# shared args
ARGS="--subject 1 \
  --debug 0 --single_sess 1 --single_val_sess 24 --average_image_reps 0 \
  --sample_batch_size 1000 --voxel_batch_size 1000 --zscore_features 1 \
  --use_precomputed_prfs 1 --prfs_model_name v2_custom --which_prf_grid 5 \
  --from_scratch 0 --date_str 0 --overwrite_sem_disc 1 \
  --do_val 1 --do_tuning 0 --do_sem_disc 0 --do_pyr_varpart 0 \
  --fitting_type texture_pyramid --n_ori_pyr 4 --n_sf_pyr 4 \
  --group_all_hl_feats 1 --pyr_pca_type pcaHL --set_lambda_per_group 1 \
  --bootstrap_data 0 --pca_pct_var 90"

for ridge in 1; do
  echo "=== running with ridge=$ridge ==="
  python3 fit_model.py --ridge $ridge $ARGS
done
