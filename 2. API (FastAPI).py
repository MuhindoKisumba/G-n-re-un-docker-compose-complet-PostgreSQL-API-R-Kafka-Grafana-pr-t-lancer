from fastapi import FastAPI
import psycopg2

app = FastAPI()

def get_db():
    return psycopg2.connect(
        dbname="epidemiologie",
        user="postgres",
        password="password",
        host="postgres"
    )

@app.get("/")
def home():
    return {"status": "API OK"}

@app.get("/data")
def get_data():
    conn = get_db()
    cur = conn.cursor()
    cur.execute("SELECT * FROM cas_epidemio")
    rows = cur.fetchall()
    return rows
