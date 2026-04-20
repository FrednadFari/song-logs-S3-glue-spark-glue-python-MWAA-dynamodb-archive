# using 3.13
import os
import pandas as pd

folder = r"C:\Users\Fred\OneDrive\Desktop\L2-Music-DynamoDB-GlueSparkPython-S3\data"


#Songs # Users # Streams
input_file = os.path.join(folder, "streams1.csv")
output_file = os.path.join(folder, "sampled_streams.csv")

df = pd.read_csv(input_file)
df.sample(frac=0.1, random_state=42).to_csv(output_file, index=False)


# print(len(df))