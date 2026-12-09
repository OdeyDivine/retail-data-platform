import pandas as pd
from src.logger import logger

def extract_table(engine, table_name, schema = "shop"):
    logger.info(f'Extracting {schema}.{table_name}...')
    try:
        query = f"SELECT * FROM {schema}.{table_name}"
        df = pd.read_sql(query, engine)
        logger.info(f"Successful extracted {len(df)} rows from {table_name}")
        return df
    except Exception as e:
        logger.error(f"Failed to extract data from {table_name}: {e}")
        return None