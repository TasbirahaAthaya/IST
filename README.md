# Title: IST: An Ontology-Guided Attention-Based Autoencoder for Interpretable Analysis of Single-Cell Transcriptomic Data

## Initial Environment Setup (Python, R)

0. Linux and Windows systems are supported. Linux is recommended.
1. Install Python 3. We have tested with Python 3.12.3, 3.11.3, and 3.10.12. Python 2 is not supported.
2. Make sure you can call python (using 'python', 'python3', or 'py' aliases) and Rscript from your terminal or command line.
3. Run setup_environment.sh (on linux) or setup_environment.bat (on Windows). Run setup_environment.sh using the following command on bash from the current directory.

```bash
    bash ./setup_environment.sh
```

```batch
    setup_environment.bat
```
4. Make sure to download all the required preprocessed data of /PBMC/pbmc_data and /mouse/mouse_data. The "dataset_pbmc.ipynb" under PBMC folder contains all the preprocessing steps for PBMC data. Similar preprocessing steps are used for mouse data. Preprocessed data and models can be downloaded from https://doi.org/10.6084/m9.figshare.30811334. Download and keep them in the correct folder.
5. Now you can run the model test codes, model training codes, or result generation codes from the terminal/command line. The test and training codes include code of two datasets: mouse and PBMC. 

## Run: Model test codes

These test codes include all the result metrics and figures used in the manuscript. We have provided trained models and required data for the test codes to run independently. You can cange the model names in "models" folder to generate the result of shuffle modle. After running these test scripts, please look at the newly created html file for the results. 

If you require to run the training codes, please follow the ["Run: Model training codes"](#run-model-training-codes) section.

#### On linux: 
To run the test code type the following commands on a terminal.

##### PBMC test code:
```bash
    source ./pythonEnv/bin/activate
    runnb -t ./Output/pbmc_test.ipynb -a ./PBMC/pbmc_test.ipynb
    jupyter nbconvert --to html ./Output/pbmc_test.ipynb
```
##### mouse test code:
```bash
    source ./pythonEnv/bin/activate
    runnb -t ./Output/mouse_test.ipynb -a ./mouse/mouse_test.ipynb
    jupyter nbconvert --to html ./Output/mouse_test.ipynb
```

#### On Windows:
To run the test code type the following commands on a command line or CMD.

##### PBMC test code:
```batch
    pythonEnv\Scripts\activate.bat
    jupyter nbconvert --execute .\PBMC\pbmc_test.ipynb --to html --output .\Output\pbmc_test.ipynb
```

##### mouse test code:
```batch
    pythonEnv\Scripts\activate.bat
    jupyter nbconvert --execute .\mouse\mouse_test.ipynb --to html --output .\Output\mouse_test.ipynb
```

## Run: Model Result codes
If you want to check the results without running the model, you can use following commands.

##### PBMC result code:
```bash
    source ./pythonEnv/bin/activate
    runnb -t ./Output/pbmc_result.ipynb -a ./PBMC/pbmc_result.ipynb
    jupyter nbconvert --to html ./Output/pbmc_result.ipynb
```
##### mouse result code:
```bash
    source ./pythonEnv/bin/activate
    runnb -t ./Output/mouse_test.ipynb -a ./mouse/mouse_test.ipynb
    jupyter nbconvert --to html ./Output/mouse_test.ipynb
```

#### On Windows:
To run the test code type the following commands on a command line or CMD.

##### PBMC result code:
```batch
    pythonEnv\Scripts\activate.bat
    jupyter nbconvert --execute .\PBMC\pbmc_result.ipynb --to html --output .\Output\pbmc_result.ipynb
```

##### mouse result code:
```batch
    pythonEnv\Scripts\activate.bat
    jupyter nbconvert --execute .\mouse\mouse_result.ipynb --to html --output .\Output\mouse_result.ipynb
```


## Run: Model training codes

To run the training code you need to have the required data. The preprocessed data is also given in the specific folder of each dataset. Running these codes will overwrite the model checkpoint files and data required for the test codes to run.


#### On linux: 
To run the test code type the following command on a terminal.

##### PBMC train:
```bash
    source ./pythonEnv/bin/activate
    runnb -a ./PBMC/pbmc_train.ipynb
```
##### mouse train:
```bash
    source ./pythonEnv/bin/activate
    runnb -a ./mouse/mouse_train.ipynb
```

#### On Windows:
To run the test code type the following command on a command line or CMD.

##### PBMC train:
```batch
    pythonEnv\Scripts\activate.bat
    jupyter nbconvert --execute .\PBMC\pbmc_train.ipynb --to html --output .\Output\pbmc_train.html
    jupyter nbconvert --execute .\PBMC\pbmc_train.ipynb --to html --output .\Output\pbmc_train.html
```
##### mouse train:
```batch
    pythonEnv\Scripts\activate.bat
    jupyter nbconvert --execute .\mouse\mouse_train.ipynb --to html --output .\Output\mouse_train.html
    jupyter nbconvert --execute .\mouse\mouse_train.ipynb --to html --output .\Output\mouse_train.html
```
