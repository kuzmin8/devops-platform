from flask import Flask, jsonify

app = Flask(__name__)


@app.get("/")
def welcome():
    return jsonify({"message": "Welcome to devops-platform!"})


@app.get("/health")
def health():
    return jsonify({"status": "healthy"}), 200


@app.get("/version")
def version():
    return jsonify({"version": "1.0.0"})


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)
