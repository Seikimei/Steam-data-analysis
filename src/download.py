# Run this script to download the latest version of the dataset from Kaggle. 
# Or you can download the dataset manually from Kaggle and place it in the `data/raw` folder.

import kagglehub
path = kagglehub.dataset_download("../data/raw")
print("Path to dataset files:", path)