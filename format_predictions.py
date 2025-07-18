import pandas as pd

input_csv = 'data/example.csv' # original data
pred_csv = 'results/predictions_5_years.csv' # prediction outputs

input_df = pd.read_csv(input_csv)
pred_df = pd.read_csv(pred_csv)

input_df.index = range(1, len(input_df) + 1)
input_df.index.name = 'row_num'

def format_perc(val):
    return round(val * 100, 1)

for t in ['Mohs/PDMA', 'WLE', 'Other']:
    for o in ['lr', 'itm', 'nm', 'dm', 'dsd']:
        col = o + ' - ' + t
        input_df[col] = -1
        for idx, row in input_df.iterrows():
            match_idx = (pred_df.row_no == idx) & (pred_df.outcome == o) & (pred_df.treatment == t)
            assert match_idx.sum() == 1
            row = pred_df.loc[match_idx].iloc[0]
            mid = format_perc(row['cif'])
            lo = format_perc(row['lower'])
            hi = format_perc(row['upper'])
            val = f'{mid} ({lo}, {hi})'
            input_df.loc[idx, col] = val

out_name = pred_csv.replace('.csv', '-formatted.xlsx')
input_df.to_excel(out_name)