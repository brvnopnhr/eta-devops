from flask import Flask, jsonify
from prometheus_client import Counter, generate_latest
from flask_cors import CORS

app = Flask(__name__)
CORS(app)

REQUEST_COUNT = Counter('backend_requests_total', 'Contagem total de requisições')

@app.route('/api/message')
def message():
    REQUEST_COUNT.inc()
    return jsonify(message="Olá do backend com métricas!")

@app.route('/metrics')
def metrics():
    return generate_latest(), 200, {'Content-Type': 'text/plain; version=0.0.4; charset=utf-8'}

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
