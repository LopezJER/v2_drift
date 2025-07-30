# 🧠 Characterizing Drift in V2 with Texture-Based Model

This pipeline extracts texture features, applies PCA, maps receptive fields, and fits a texture-based model to analyze representational drift in area V2 of the visual cortex.

---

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

> ⚙️ The underlying Python functions (e.g., `texture_statistics_features()`) have been modified for **memory efficiency** via chunked processing and explicit garbage collection.


⏱ **Note**: Each subject takes approximately **2 days** to process on Colab.  
Once the raw features are saved to Drive, you can **uncomment the PCA block** and rerun the scripts.

---

## 📉 2. Principal Component Analysis (PCA)

Run PCA on the subject-specific features using:

```bash
!bash /content/drive/MyDrive/V2_drift/texturemodel/code/run/perform_pca.sh
```

✅ PCA Completed: **Subject 1**  
⏳ Pending: **Subjects 7–8**

---

It takes about a day to complete one subject's PCA features.

## 🎯 3. pRF Fits

To map NSD-derived population receptive fields onto the **log-polar grid** from Henderson (2022):

- 📍 Use **Euclidean distance** to locate the closest receptive field center  
- 🔲 Use **Intersection-over-Union (IoU)** to find the best-matching pRF size

📝 Run this notebook to compute and save pRF mappings:

```
pRF fits.ipynb
```

---

## 🧩 4. Model Fitting

Fit the model using the PCA-compressed features and pRF mappings:

```bash
!bash /content/drive/MyDrive/V2_drift/texturemodel/code/run/fit_pyramid_prfs.sh
```

---

## 💻 Interactive Workflow

Run the full pipeline on Colab here:  
🔗 [Open in Google Colab](https://colab.research.google.com/drive/1jvlb9hXbtx8fBxSwuJ8YvPkHq3wlWBPq?authuser=2)

---

## 📌 Notes

- Scripts are designed for **Google Colab** with **Google Drive integration**
- Make sure all paths in bash scripts reflect your Drive structure
- Complete **feature extraction** and **PCA** before proceeding to model fitting

---

## 🧪 Citation & Acknowledgment

If you use or adapt this codebase, please cite the relevant sources (e.g., **NSD dataset**, **Henderson 2022**).  
_Citation details to be added here._

---
