from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/')
def home():
    return jsonify(message="Projeto DevOps - Fase 1 em Execucao", status="sucesso")

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
