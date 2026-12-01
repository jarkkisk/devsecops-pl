from flask import Flask, request, abort

app = Flask(__name__)


@app.route("/")
def home():
    return "Hello DevSecOps!"


@app.route("/health")
def health():
    return {"status": "ok"}


@app.route("/admin")
def admin():
    if request.headers.get("X-API-Key") != "password12345":
        abort(403)
    return {"secret": "admin data"}


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)
