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

# go to folder where script is located
cd ${ROOT}texturemodel/code/feature_extraction

debug=0
use_node_storage=0
n_ori=4
n_sf=4
batch_size=1000
which_prf_grid=5

sublist=(1)

# for subj in ${sublist[@]}
# do
#     # Try with python -c to test numpy import first
#     python3 -c "import numpy; print('Numpy import successful')"
    
#     python3 extract_pyramid_texture_features.py --subject $subj --use_node_storage $use_node_storage --n_ori=$n_ori --n_sf=$n_sf --batch_size $batch_size --debug $debug --which_prf_grid $which_prf_grid 
# done

max_pc_to_retain=100
min_pct_var=90
pca_type=pcaHL
save_weights=1

for subject in ${sublist[@]}
do
    
    python3 pca_texture_feats.py --subject $subject --debug $debug --max_pc_to_retain $max_pc_to_retain --min_pct_var $min_pct_var --pca_type $pca_type --which_prf_grid $which_prf_grid --min_pct_var $min_pct_var --save_weights $save_weights 

done