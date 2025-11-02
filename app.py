"""
Simple Flask Web Server for Docker Learning
This is a basic webserver to demonstrate Docker containerization
"""

from flask import Flask, jsonify
from datetime import datetime

# Create a Flask application instance
app = Flask(__name__)

# Root route - returns a simple welcome message
@app.route('/')
def home():
    return """
    <h1>Welcome to Your Dockerized Flask App!</h1>
    <p>This is a simple webserver running in a Docker container.</p>
    <p>Try these routes:</p>
    <ul>
        <li><a href="/hello">/hello</a> - Get a greeting</li>
        <li><a href="/time">/time</a> - Check the current server time</li>
        <li><a href="/health">/health</a> - Health check endpoint</li>
    </ul>
    """

# Hello route - returns a JSON greeting
@app.route('/hello')
def hello():
    return jsonify({
        "message": "Hello from Docker!",
        "status": "success"
    })

# Time route - returns the current server time
@app.route('/time')
def get_time():
    current_time = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    return jsonify({
        "server_time": current_time,
        "timezone": "UTC"
    })

# Health check route - useful for deployment monitoring
@app.route('/health')
def health():
    return jsonify({
        "status": "healthy",
        "service": "flask-docker-app"
    })

# Run the application
# In production (Docker), Flask will use the environment variables
if __name__ == '__main__':
    # Development mode - not used in Docker, but useful for local Python testing
    app.run(host='0.0.0.0', port=5000, debug=True)
