# Characterizing drift in V2 with texture model


## 1. Feature Extraction
The process that worked for me 

Run the feature extraction script 
```
! bash texturemodel/code/run/extract_texture_feats.sh
```
Note that the Python scripts associated with this bash file like texture_statistics_features()  have been modified for memory effiency, incorporating chunking and explicit garbage collection.

In my implementation I also ran 2 batches simultaneously with Colab, without PCA yet/commenting out PCA:

```
! bash /content/drive/MyDrive/V2_drift/texturemodel/code/run/extract_texture_feats_second.sh
```
Feature extraction with Colab runtimess take ~2 days per subject. Once the results of the feature extraction, you can uncomment the part of the script responsible for PCA and run it as the features have been saved to drive.

## 2. PCA

To run PCA on subject-specific features:

```
! bash /content/drive/MyDrive/V2_drift/texturemodel/code/run/perform_pca.sh
```

Subject 1 PCA features has already been done; Subjects 7-8's PCA still have to be performed.

## 3. pRF Fits

In generating the pRF fits, we derive the NSD pRF fits and map it to the log-polar grid in Henderson (2022) using Euclidean distance to find the nearest receptive field, and IOU to find the best-matching pRF size.

The notebook to derive and save the pRF fits is pRF fits.ipynb

## 4. Model Fitting

To fit the model based on the subject-specific PCA features, run this code:

```
!bash /content/drive/MyDrive/V2_drift/texturemodel/code/run/fit_pyramid_prfs.sh
```


https://colab.research.google.com/drive/1jvlb9hXbtx8fBxSwuJ8YvPkHq3wlWBPq?authuser=2
