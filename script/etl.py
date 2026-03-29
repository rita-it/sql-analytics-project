import os,pandas as pd
from sqlalchemy import create_engine

def main():
    engine = create_engine(os.getenv("DB_URL"))

    #Extract data
    df = pd.read_csv("data/online_retail.csv")
    
    #Clean data
    df = df.dropna(subset=["CustomerID"])
    df = df[df["Quantity"]>0]
    df = df[df["UnitPrice"]>0]
    df = df[~df["InvoiceNo"].astype(str).str.startswith("C")]
    
    #Transform แยก Table
    # customers
    df_customers = df[["CustomerID","Country"]].drop_duplicates()
    df_customers.columns = ["customer_id","country"]

    # products
    df_products = df[["StockCode","Description"]].drop_duplicates()
    df_products.columns = ["stock_code","description"]

    #orders
    df_orders = df[["InvoiceNo","CustomerID","InvoiceDate"]].drop_duplicates()
    df_orders.columns = ["invoice_no","customer_id","invoice_date"]

    #order_items
    df_items = df[["InvoiceNo","StockCode","Quantity","UnitPrice"]].drop_duplicates()
    df_items.columns = ["invoice_no","stock_code","quantity","unit_price"]

    #load
    df_customers.to_sql("customers", engine, if_exists="replace", index=False)
    df_products.to_sql("products", engine, if_exists="replace", index=False)
    df_orders.to_sql("orders", engine, if_exists="replace", index=False)
    df_items.to_sql("order_items", engine, if_exists="replace", index=False)
    print("Loaded successful!")
    
if __name__ == "__main__":
    main()
    