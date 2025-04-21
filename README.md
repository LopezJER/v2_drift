# Characterizing drift in V2 with texture model


## Feature Extraction with PCA
The process that worked for me <\break>
Run the feature extraction script <\break>
```
! bash texturemodel/code/run/extract_texture_feats.sh
```
Note that the Python scripts associated with this bash file like texture_statistics_features()  have been modified for memory effiency, incorporating chunking and explicit garbage collecction.

In my implementation I also ran 2 batches simultaneously with Colab, without PCA yet/commenting out PCA:

```
! bash /content/drive/MyDrive/V2_drift/texturemodel/code/run/extract_texture_feats_second.sh
```
Feature extraction with Colab runtimess take ~2 days per subject. Once the results of the feature extraction, you can uncomment the part of the script responsible for PCA and run it as the features have been saved to drive.


# pRF Fits
In generating the pRF fits, we derive the NSD pRF fits and map it to the log-polar grid in Henderson (2022) using Euclidean distance to find the nearest receptive field, and IOU to find the best-matching pRF size.
