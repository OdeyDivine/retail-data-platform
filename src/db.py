from sqlalchemy import create_engine
import psycopg2
from src.config import SOURCE_DB_CONFIG, WAREHOUSE_DB_CONFIG

def get_source_engine():
    cfg = SOURCE_DB_CONFIG
    if not cfg["host"]:
        return None
    url = f"postgresql://{cfg['user']}:{cfg['password']}@{cfg['host']}:{cfg['port']}/{cfg['dbname']}"
    return create_engine(url)

def get_warehouse_engine():
    cfg = WAREHOUSE_DB_CONFIG
    url = f"postgresql://{cfg['user']}:{cfg['password']}@{cfg['host']}:{cfg['port']}/{cfg['dbname']}"
    return create_engine(url)