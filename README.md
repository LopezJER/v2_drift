# 🧠 Characterizing Drift in V2 with Texture-Based Model

This pipeline extracts texture features, applies PCA, maps receptive fields, and fits a texture-based model in area V2 of the visual cortex. Much of the code is based on [Henderson's texture model source code](https://github.com/mmhenderson/texturemodel), which we've modified and optimized for Colab and for representational drift analysis.
  
### 📌 Quick Navigation
- [🔍 1. Feature Extraction](#-1-feature-extraction)
- [📉 2. Principal Component Analysis (PCA)](#-2-principal-component-analysis-pca)
- [🎯 3. pRF Fits](#-3-prf-fits)
- [🧩 4. Model Fitting on Whole Dataset](#-4-model-fitting)
- [5. Session-wise Model Fitting and Cross-Validation](#-5-sessionwise-model-fitting-and-cross-validation)


## 🔍 1. Feature Extraction

This is the primary feature extraction script:

```bash
!bash texturemodel/code/run/extract_texture_feats.sh
```

Using Colab Runtime, we can only process half (~5000/10000) of a subject's NSD images. Therefore, we need to run two parallel batches assuming Colab:

```bash
!bash /content/drive/MyDrive/V2_drift/texturemodel/code/run/extract_texture_feats.sh #(first 5000 images)
``` 

```bash
!bash /content/drive/MyDrive/V2_drift/texturemodel/code/run/extract_texture_feats_second.sh #(last 5000 images)
```

Command Line Args

- subj: NSD Subject number (1, 2, 3, ..., 8)
- n_ori: number of orientations
- n_sf: number of spatial frequencies
- batch_size: batch size to process NSD images
- debug: 0 or 1 (debug mode)
- which_prf_grid: which of Maggie's prf grid should be used (e.g., 5 as per her paper)

python3 extract_pyramid_texture_features.py --subject $subj --n_ori=$n_ori --n_sf=$n_sf --batch_size $batch_size --debug $debug --which_prf_grid 


Run the full pipeline on Colab here:  
🔗 [First Batch](https://colab.research.google.com/drive/18lC0big4qsuABpeNeWgMcWgYJhgwY7pM?authuser=2)
🔗 [Second Batch](https://colab.research.google.com/drive/13bE3FdDYKwIQ_VGpmnv7vU_0oA-KIsk5?authuser=2)

---

> ⚙️ The underlying Python functions (e.g., `texture_statistics_features()`) have been modified for **memory efficiency** via chunked processing and explicit garbage collection.


⏱ **Note**: Each subjects' features takes approximately **2 days** to process on Colab.  In one Colab session, I do only feature extraction (no PCA yet), because it will take too long for Colab runtime.

---

## 📉 2. Principal Component Analysis (PCA)

Run PCA on the subject-specific features using:

```bash
!bash /content/drive/MyDrive/V2_drift/texturemodel/code/run/perform_pca.sh
```

Run a sample PCA pipeline (95% variance explained) on Colab here:  
🔗 [PCA Sample](https://colab.research.google.com/drive/1OF4xTiu8eE1GfgFYncFO3GnQvvl6yaD4?authuser=2)

✅ PCA Completed: **Subject 1**  
⏳ Pending: **Subjects 7–8**

---

It takes about a day to complete one subject's PCA features.

Command Line Args:

- max_pc_to_retain: Maximum principal components to retain
- min_pct_var: The minimum explained variance by the components
- pca_type: Perform PCA on high-level features only? (HL) Or on all (all)
- which_prf_grid: Which of Maggie's grids to use (e.g., 5 as per her article)
- save_weights: save PCA weights or not


    python3 pca_texture_feats.py --subject $subject --debug $debug --max_pc_to_retain $max_pc_to_retain --min_pct_var $min_pct_var --pca_type $pca_type --which_prf_grid $which_prf_grid --min_pct_var $min_pct_var --save_weights $save_weights 

## 🎯 3. pRF Fits

To map NSD-derived population receptive fields onto the **log-polar grid** from Henderson (2022):

- 📍 Use **Euclidean distance** to locate the closest receptive field center  
- 🔲 Use **Intersection-over-Union (IoU)** to find the best-matching pRF size

📝 Run this notebook to compute and save pRF mappings:

🔗 [PRF Fits Conversion](https://colab.research.google.com/drive/1MKytna-lUt0gfrJ382kiZCHk-ZainZM-?authuser=2)

---

## 🧩 4. Model Fitting

Fit the model using the PCA-compressed features and pRF mappings:

```bash
!bash /content/drive/MyDrive/V2_drift/texturemodel/code/run/fit_pyramid_prfs.sh
```

Run a sample model fitting (Subject 1, using PCA features explaining 20 pct of the variance of the original data) on Colab here:  
🔗 [Sample Model Fitting](https://colab.research.google.com/drive/1jvlb9hXbtx8fBxSwuJ8YvPkHq3wlWBPq?authuser=2)

Important Command Line Args:

- use_precomputed_prfs (int): whether or not to use precomputed prfs or to make prf fitting part of the training
- prfs_model_name (str): string name to determine the type of model fits, and the path to the precomputed pRFs. For the current setup, the precomputed pRFs are located in '/content/drive/MyDrive/V2_drift/prf_indices/subj01_normalized_final_best_prf_indices_V2.npy' based on the Notebook from #3. pRF fits
- pca_pct_var (int): Required variance explained by PCA-derived features

## 🧩 5. Sessionwise Model Fitting and Cross Validation 
(Experimental)

Fit the model on individual sessions:

```bash
!bash /content/drive/MyDrive/V2_drift/texturemodel/code/run/fit_pyramid_prfs_single.sh
```

Cross-validate the model trained on individual sessions on other sessions:
```bash
!bash /content/drive/MyDrive/V2_drift/texturemodel/code/run/crossval_pyramid_prfs.sh
```


Run these notebooks to see sessionwise model fitting and cross-validation in action:  
🔗 [Sessionwise Fitting](https://colab.research.google.com/drive/18T2jaMmlwJdaUtlfQiRveln-mudzOS1U?usp=sharing)
🔗 [Sessionwise Cross-validation](https://colab.research.google.com/drive/1WlWe-b5wCE-hXvWDo3qIGYWq867n9x50?usp=sharing))

Drift Analysis: [https://colab.research.google.com/drive/1R3V7KTRD5CAZW7eV90HJYBaI34CaauZV](https://colab.research.google.com/drive/1R3V7KTRD5CAZW7eV90HJYBaI34CaauZV)

Important Command Line Args:
- whole_session_split (1/0): enable for sessionwise model fitting or cross-validation
- single_sess (int, 0-indexed): session number to train model on
- single_val_sess (int, 0-indexed): session number to validate model on, if any (can be empty if training only)
- from_scratch (1/0): train from scratch=1, or load previous model=0 (useful for validating an already trained model)
- do_val (1/0): toggle to do validation; if doing cross-session validation, single_val_sess must be filled.

