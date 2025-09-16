#!/bin/bash

# Print Python version and location 
which python3
python3 --version

# Install required packages directly
pip install numpy
pip install pyrtools

# Set root and library directory paths
ROOT=/content/drive/MyDrive/V2_drift/
LIB_DIR1=${ROOT}texturemodel/
LIB_DIR2=${ROOT}texturemodel/code/
LIB_DIR3=${LIB_DIR2}/utils

# Add all custom directories to PYTHONPATH
export PYTHONPATH=${LIB_DIR1}:${LIB_DIR2}:${LIB_DIR3}:$PYTHONPATH

# Display the PYTHONPATH and installed packages for debugging
echo "PYTHONPATH: $PYTHONPATH"
pip freeze | grep numpy

# Move to directory containing PCA script
cd ${ROOT}texturemodel/code/feature_extraction

# ---- Config ----
debug=0
save_weights=1
which_prf_grid=5
max_pc_to_retain=100
min_pct_var=20  # % variance explained
sublist=(2)     # List of subject numbers

# ---- Run PCA (pcaHL and pcaAll separately) ----
for subject in "${sublist[@]}"
do
    for pca_type in pcaAll
    do
        echo "Running PCA for subject $subject, type: $pca_type"
        python3 pca_texture_feats.py \
            --subject $subject \
            --debug $debug \
            --max_pc_to_retain $max_pc_to_retain \
            --min_pct_var $min_pct_var \
            --pca_type $pca_type \
            --which_prf_grid $which_prf_grid \
            --save_weights $save_weights
    done
done
