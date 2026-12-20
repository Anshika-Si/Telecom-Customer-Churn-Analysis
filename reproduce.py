"""Reproduce IBM churn metrics and add a five-way segmentation. See README."""
from pathlib import Path
import sqlite3
import sys
import pandas as pd

HERE = Path(__file__).resolve().parent
source = Path(sys.argv[1]) if len(sys.argv) > 1 else HERE / "data/telco_customer_churn.csv"
d = pd.read_csv(source)
assert d.shape == (7043,33)
d.columns = d.columns.str.strip().str.lower().str.replace(" ", "_")
d = d.rename(columns={"customerid":"customer_id"})
assert d.customer_id.is_unique and d.customer_id.notna().all()
assert d.churn_label.map({"Yes":1, "No":0}).equals(d.churn_value)
assert d.churn_reason.isna().equals(d.churn_label.eq("No"))
d["churn_reason"] = d.churn_reason.fillna("Not Applicable")
# Whitespace strings are invisible to a plain missing-value check.
d["total_charges"] = pd.to_numeric(d.total_charges.str.strip(), errors="coerce")
assert d.total_charges.isna().sum() == 11
assert d.loc[d.total_charges.isna(),"tenure_months"].eq(0).all()
d["customer_key"] = range(1,len(d)+1)
d["tenure_band"] = pd.cut(d.tenure_months,[-1,12,24,48,100],
                          labels=["0-12","13-24","25-48","49+"])
d["charge_band"] = pd.cut(d.monthly_charges,[0,35,70,float("inf")],right=False,
                          labels=["Below $35","$35 to <$70","$70+"])
print("Customers, churned, rate:",len(d), d.churn_value.sum(), d.churn_value.mean())
for key in ["contract","internet_service","payment_method","tenure_band","charge_band"]:
    print(d.groupby(key,observed=True).churn_value.agg(["size","sum","mean"]))
combos = d.groupby(["contract","internet_service","payment_method"]).churn_value
print(combos.agg(["size","sum","mean"]).nlargest(5,"mean"))
print(d.loc[d.churn_value.eq(1),"churn_reason"].value_counts().head())
m = d.contract.eq("Month-to-month")
f = d.internet_service.eq("Fiber optic")
e = d.payment_method.eq("Electronic check")
d["segment"] = d.contract.map({"One year":"D","Two year":"E"})
d.loc[m,"segment"] = "C"
d.loc[m & f,"segment"] = "B"
d.loc[m & f & e,"segment"] = "A"
assert d.segment.notna().all()
fields = ["customer_key","contract","internet_service","payment_method","tenure_months",
          "tenure_band","monthly_charges","charge_band","churn_value","churn_reason","segment"]
d[fields].to_csv(HERE / "Customers.csv",index=False)
with sqlite3.connect(":memory:") as conn:
    d[fields].to_sql("customers",conn,index=False)
    result = pd.read_sql_query((HERE / "segments.sql").read_text(encoding="utf8"),conn)
    print(result.to_string(index=False))
    assert (result.customers_n.sum(),result.churned.sum()) == (7043,1869)
    assert result.loc[0,["customers_n","churned"]].tolist() == [1307,789]
    check = d.groupby("segment").churn_value.agg(["size","sum"])
    assert check.values.tolist() == result.sort_values("code")[["customers_n","churned"]].values.tolist()
