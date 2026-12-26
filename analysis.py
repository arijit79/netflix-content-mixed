"""Netflix content cleaning + summary (Python/pandas)."""
import pandas as pd
df = pd.read_csv("data/netflix_titles_cleaned.csv")
print(df.shape)
print(df["type"].value_counts(normalize=True).mul(100).round(1))
print(df["country"].value_counts().head(8))
print(df.groupby("listed_in").size().sort_values(ascending=False))
