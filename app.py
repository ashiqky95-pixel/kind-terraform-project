from flask import Flask
import os

app = Flask(__name__)

@app.route('/')
def hello():
    # Get a greeting from an environment variable, default to "Hello"
    greeting = os.environ.get("GREETING", "Hello")
    return f"{greeting}, world! I'm running in Kubernetes."

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080)
