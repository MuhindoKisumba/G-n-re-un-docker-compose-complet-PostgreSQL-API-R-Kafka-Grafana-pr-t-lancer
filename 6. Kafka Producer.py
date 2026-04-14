from kafka import KafkaProducer
import json, time, random

producer = KafkaProducer(
    bootstrap_servers='kafka:9092',
    value_serializer=lambda v: json.dumps(v).encode('utf-8')
)

while True:
    data = {
        "region": "Goma",
        "cas": random.randint(10, 200)
    }
    producer.send("epidemie", data)
    time.sleep(2)
