import pandas as pd
import json
import os

base_dir = 'TestOutput' #Where csvs ares 
output_json = "Test_center_json.json"

pocket_name = 'rank' #pockets numbers
cx , cy, cz = 'center_x' ,'center_y', 'center_z'
 
results = {}

for folder in os.listdir(base_dir):
    folder_path = os.path.join(base_dir, folder)
    csv_file = os.path.join(folder_path, f"{folder}_predictions.csv")
    df = pd.read_csv(csv_file)
    df.columns = df.columns.str.strip() # keep columns clean

    pockets = {}

    for index, row in df.iterrows():
        key = str(row[pocket_name])
        values = [row[cx],row[cy],row[cz]]
        pockets[key]= values

    results[folder] = pockets

#create a json with df name
with open(output_json, "w") as file:
    json.dump(results,file, indent =2)
    print("Results are saved in center_json.json!")

