import pandas as pd
from sqlalchemy import create_engine
import os

# ⚙️ CONFIGURAÇÕES — ajuste aqui
USUARIO = "root"
SENHA   = ""   # <- adicione sua senha mysql
HOST    = "localhost"
BANCO   = "olist_db"

# Pasta onde estão os CSVs
PASTA = os.path.join(os.path.dirname(__file__), "DATA")

# Conexão com o MySQL
engine = create_engine(f"mysql+mysqlconnector://{USUARIO}:{SENHA}@{HOST}/{BANCO}")

# Mapeamento: arquivo CSV -> nome da tabela
arquivos = {
    "olist_customers_dataset.csv"       : "olist_customers_dataset",
    "olist_sellers_dataset.csv"         : "olist_sellers_dataset",
    "olist_products_dataset.csv"        : "olist_products_dataset",
    "olist_orders_dataset.csv"          : "olist_orders_dataset",
    "olist_order_items_dataset.csv"     : "olist_order_items_dataset",
    "olist_order_payments_dataset.csv"  : "olist_order_payments_dataset",
    "olist_order_reviews_dataset.csv"   : "olist_order_reviews_dataset",
    "product_category_name_translation.csv": "product_category_translation",
}

for arquivo, tabela in arquivos.items():
    caminho = os.path.join(PASTA, arquivo)
    print(f"📥 Importando {arquivo}...")
    try:
        df = pd.read_csv(caminho, encoding="utf-8")
        df.to_sql(tabela, con=engine, if_exists="replace", index=False)
        print(f"   ✅ {len(df):,} linhas importadas na tabela '{tabela}'")
    except Exception as e:
        print(f"   ❌ Erro em {arquivo}: {e}")

print("\n🎉 Importação concluída!")