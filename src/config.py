import os
from dotenv import load_dotenv


load_dotenv()

SOURCE_DB_CONFIG ={
    "host": os.getenv("SOURCE_DB_HOST"),
    "port": os.getenv("SOURCE_DB_PORT"),
    "dbname": os.getenv("SOURCE_DB_NAME"),
    "user": os.getenv("SOURCE_DB_USER"),
    "password": os.getenv("SOURCE_DB_PASSWORD")
}

WAREHOUSE_DB_CONFIG = {
    "host": os.getenv("WAREHOUSE_DB_HOST"),
    "port": os.getenv("WAREHOUSE_DB_PORT"),
    "dbname": os.getenv("WAREHOUSE_DB_NAME"),
    "user": os.getenv("WAREHOUSE_DB_USER"),
    "password": os.getenv("WAREHOUSE_DB_PASSWORD")
}
