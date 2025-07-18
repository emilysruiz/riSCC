# riSCC
This code is provided to apply the riSCC model proposed in [riSCC: A personalized risk model for the development of poor outcomes in cutaneous squamous cell carcinoma](https://pubmed.ncbi.nlm.nih.gov/40024391/).

To run, perform the following steps:
1. Create a csv of the tumor/patient data according to the Data Formatting table below. An example is provided as `data/example.csv`
2. In run_riSCC.R, replace `data/example.csv` with the path to your file.
3. Run the model: `Rscript run_riSCC.R`
4. (Optional) Format the predictions into an Excel file: `python format_predictions.py`

## Data Formatting
The data must be formatted in a specific way to be compatible with the models. Below is a table that describes the required format for each factor:

| Factor            | Column Name            | Format Input                                                    |
|-------------------|------------------------|-----------------------------------------------------------------|
| Age               | age_clean              | In years                                                        |
| Gender            | gender                 | 0 = male, 1 = female                                            |
| Immunosuppression | immunosuppressed_clean | 0 = no, 1= immunosuppressed                                     |
| Diameter          | diameter_clean         | In mm, i.e. 1 cm => 10                                          |
| Differentiation   | diff_cat_clean         | 0 = well, 1 = moderate, 2 = poor                                |
| LVI               | lvi                    | 0 = no, 1 = yes                                                 |
| Depth             | depth_3way             | 0 = dermis, 1 = subcutaneous fat, 2 = deeper than subcutaneous  |
| PNI               | pni_binary             | 0 = no, 1 = yes                                                 |
| Location          | head_or_neck           | 0 = trunk/extremities, 1 = head/neck                            |
| Recurrent         | initial_recurrent      | 0 = no, 1 = yes                                                 |

The file `data/example.csv` contains a synthetic patient with its associated covariates.

## Output format
The output of `run_riSCC.R` will be a csv file containing all predictions for all outcomes, i.e. local recurrence (lr), in-transit metastasis (itm), nodal metastasis (nm), distant metastasis (dm), and disease-specific death (dsd). 
The `format_predictions.py` script will concatenate these predictions to the original input data csv and generate a combined Excel file. 

## Requirements
The code requires the following R packages:
- `prodlim`
- `riskRegression`

## Further information
Please refer to https://riscc.scoutconsortium.org/ for further information about the riSCC tool and its disclaimers. The provided code is intended for research and educational purposes only.
