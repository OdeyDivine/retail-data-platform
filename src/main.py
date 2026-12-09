from src.db import get_source_engine, get_warehouse_engine
from src.extract import extract_table
from src.load import load_to_staging
from src.logger import logger
from sqlalchemy import text

TABLES = [
    "categories", "customers", "addresses", 
    "products", "orders", "order_items", "payments"
]

def run_pipeline():
    logger.info("--- Starting Pipeline Run ---")
    
    source_engine = get_source_engine()
    warehouse_engine = get_warehouse_engine()

    if not source_engine:
        logger.error("Source engine failed to initialize. Check .env")
        return

    with warehouse_engine.connect() as conn:
        conn.execute(text("CREATE SCHEMA IF NOT EXISTS staging;"))
        conn.commit()

    for table in TABLES:
        df = extract_table(source_engine, table)
        load_to_staging(df, table, warehouse_engine)
        
    logger.info("--- Pipeline Run Complete ---")

if __name__ == "__main__":
    run_pipeline()