from fastapi import FastAPI

app = FastAPI()

@app.post("/submit")
async def submit_data(data: dict):
    return {"message": "Data received", "data": data}
