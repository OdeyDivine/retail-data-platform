from src.logger import logger

def load_to_staging(df, table_name, engine):
    if df is None or df.empty:
        logger.warning(f"Skipping load for {table_name} - no data.")
        return
        
    logger.info(f"Loading {len(df)} rows into staging.{table_name}...")
    try:
        df.to_sql(
            name=table_name, 
            con=engine, 
            schema="staging", 
            if_exists="replace", 
            index=False
        )
        logger.info(f"Successfully loaded {table_name} to staging.")
    except Exception as e:
        logger.error(f"Failed to load {table_name}: {e}")