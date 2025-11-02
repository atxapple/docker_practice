# Docker + Flask + Railway Tutorial

A beginner-friendly project to learn Docker containerization, Git version control, and deployment to Railway.

## What You'll Learn

- Docker fundamentals (images, containers, layers)
- Building and running Docker containers locally
- Git version control workflow
- Deploying containerized apps to Railway
- Real-world development → deployment pipeline

---

## Project Structure

```
docker_practice/
├── app.py              # Flask web application
├── requirements.txt    # Python dependencies
├── Dockerfile          # Docker build instructions
├── .dockerignore       # Files excluded from Docker builds
├── .gitignore          # Files excluded from Git
└── README.md           # This file
```

---

## Prerequisites

Before starting, install these tools:

1. **Docker Desktop**: [https://www.docker.com/products/docker-desktop](https://www.docker.com/products/docker-desktop)
   - After installation, verify: `docker --version`

2. **Git**: [https://git-scm.com/downloads](https://git-scm.com/downloads)
   - After installation, verify: `git --version`

3. **Railway Account**: [https://railway.app/](https://railway.app/)
   - Sign up with your GitHub account (makes deployment easier)

---

## Understanding Docker Concepts

### What is Docker?

Docker packages your application and all its dependencies into a **container** - a lightweight, isolated environment that runs consistently everywhere (your laptop, a server, the cloud).

### Key Concepts

#### 1. Image
A **Docker image** is like a blueprint or template. It contains:
- Your application code
- The runtime environment (Python, Node.js, etc.)
- System libraries and dependencies
- Configuration

Think of it like a **class** in object-oriented programming.

#### 2. Container
A **container** is a running instance of an image. You can run multiple containers from the same image.

Think of it like an **object** instantiated from a class.

#### 3. Dockerfile
A text file with instructions for building an image. Each instruction creates a **layer**.

#### 4. Layers
Docker builds images in layers (like a stack of pancakes). Each Dockerfile instruction creates a new layer:
- `FROM`: Base layer (the OS and runtime)
- `COPY`: Adds files
- `RUN`: Executes commands
- `CMD`: Defines what runs when container starts

**Why layers matter**: Docker caches unchanged layers, making rebuilds super fast!

#### 5. Registry
A storage location for Docker images. Docker Hub is the default public registry.

---

## Part 1: Understanding the Code

### Flask Application (app.py)

Our simple webserver has 4 routes:

- `/` - Home page with HTML
- `/hello` - Returns JSON greeting
- `/time` - Returns current server time
- `/health` - Health check (useful for monitoring)

### Requirements (requirements.txt)

Lists Python packages to install:
- **Flask**: The web framework
- **Gunicorn**: Production-grade WSGI server (better than Flask's built-in server)

### Dockerfile Breakdown

The Dockerfile has detailed comments, but here's the flow:

1. Start with Python 3.11 on Alpine Linux (small base image)
2. Set working directory to `/app`
3. Copy `requirements.txt` and install dependencies
4. Copy application code
5. Expose port 5000
6. Run Gunicorn server when container starts

**Pro tip**: We copy `requirements.txt` before code to leverage Docker's layer caching. If you only change code, Docker won't reinstall dependencies!

---

## Part 2: Git Setup and Version Control

### Initialize Git Repository

```bash
# Initialize a new Git repository
git init

# Check the status (see untracked files)
git status

# Add all files to staging area
git add .

# Create your first commit
git commit -m "Initial commit: Flask Docker app"

# View commit history
git log
```

### Basic Git Workflow

Every time you make changes:

```bash
# 1. Check what changed
git status

# 2. See the actual changes
git diff

# 3. Stage files for commit
git add <filename>
# or add everything:
git add .

# 4. Commit with descriptive message
git commit -m "Add new feature"

# 5. Push to remote repository (after linking to GitHub/Railway)
git push origin main
```

### Connect to GitHub (Optional but Recommended)

```bash
# Create a new repository on GitHub, then:
git remote add origin https://github.com/yourusername/docker-practice.git
git branch -M main
git push -u origin main
```

---

## Part 3: Building and Running Locally

### Build the Docker Image

```bash
# Build an image tagged as "flask-app"
docker build -t flask-app .
```

**What happens**:
1. Docker reads the Dockerfile
2. Downloads the Python base image (if not cached)
3. Executes each instruction, creating layers
4. Tags the final image as "flask-app"

The `.` at the end means "use the current directory as build context".

### View Images

```bash
# List all Docker images
docker images

# You should see:
# REPOSITORY    TAG       IMAGE ID       CREATED          SIZE
# flask-app     latest    abc123def456   2 minutes ago    62MB
```

### Run a Container

```bash
# Run the container, mapping port 5000
docker run -p 5000:5000 flask-app
```

**Explanation**:
- `-p 5000:5000`: Maps port 5000 on your computer to port 5000 in the container
  - Format: `-p <host-port>:<container-port>`
- `flask-app`: The image to run

**Visit**: [http://localhost:5000](http://localhost:5000)

### Run in Detached Mode (Background)

```bash
# Run in background and give it a name
docker run -d -p 5000:5000 --name my-flask-app flask-app
```

**Flags**:
- `-d`: Detached mode (runs in background)
- `--name`: Give the container a friendly name

### Managing Containers

```bash
# List running containers
docker ps

# List all containers (including stopped)
docker ps -a

# Stop a container
docker stop my-flask-app

# Start a stopped container
docker start my-flask-app

# Remove a container
docker rm my-flask-app

# View container logs
docker logs my-flask-app

# Follow logs in real-time
docker logs -f my-flask-app
```

### Interactive Shell Access

```bash
# Execute bash inside the running container
docker exec -it my-flask-app /bin/sh

# Now you're inside the container!
# Try: ls, pwd, python --version, exit
```

---

## Part 4: Testing Your Application

### Test Routes Locally

While your container is running:

```bash
# Home page
curl http://localhost:5000/

# Hello endpoint (JSON)
curl http://localhost:5000/hello

# Time endpoint
curl http://localhost:5000/time

# Health check
curl http://localhost:5000/health
```

Or just open these URLs in your browser!

---

## Part 5: Deploying to Railway

Railway can automatically detect and deploy Dockerfiles from Git repositories.

### Method 1: Deploy from GitHub (Recommended)

1. **Push your code to GitHub** (see Git instructions above)

2. **Create a new project on Railway**:
   - Go to [https://railway.app/](https://railway.app/)
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Authorize Railway to access your GitHub
   - Select your `docker-practice` repository

3. **Railway automatically**:
   - Detects the Dockerfile
   - Builds the Docker image
   - Deploys the container
   - Assigns a public URL

4. **Configure the port** (if needed):
   - Railway detects `EXPOSE 5000` in Dockerfile
   - If not automatic, add environment variable: `PORT=5000`

5. **Get your URL**:
   - Click "Settings" → "Generate Domain"
   - Your app will be live at `https://your-app.railway.app`

### Method 2: Deploy from Local Directory

```bash
# Install Railway CLI
npm install -g @railway/cli

# Login to Railway
railway login

# Initialize Railway project
railway init

# Deploy
railway up

# Open in browser
railway open
```

### Automatic Deployments

Once connected to GitHub, Railway automatically redeploys when you push changes:

```bash
# Make changes to your code
# Then:
git add .
git commit -m "Update welcome message"
git push origin main

# Railway automatically detects the push and redeploys!
```

---

## Part 6: Making Changes and Redeploying

Let's practice the full development cycle:

### 1. Make a Code Change

Edit `app.py` and change the welcome message:

```python
@app.route('/')
def home():
    return """
    <h1>🚀 My Awesome Dockerized App v2.0!</h1>
    <p>I just updated this!</p>
    """
```

### 2. Test Locally

```bash
# Rebuild the image
docker build -t flask-app .

# Stop old container
docker stop my-flask-app
docker rm my-flask-app

# Run new container
docker run -d -p 5000:5000 --name my-flask-app flask-app

# Test
curl http://localhost:5000/
```

### 3. Commit and Push

```bash
git add app.py
git commit -m "Update welcome message to v2.0"
git push origin main
```

### 4. Watch Railway Deploy

- Go to your Railway dashboard
- You'll see a new deployment starting
- Railway builds the Docker image
- Deploys the new container
- Your changes are live!

---

## Common Docker Commands Reference

### Image Commands

```bash
docker images                    # List images
docker build -t <name> .        # Build image
docker rmi <image-id>           # Remove image
docker pull <image-name>        # Download image from registry
docker push <image-name>        # Upload image to registry
```

### Container Commands

```bash
docker ps                        # List running containers
docker ps -a                     # List all containers
docker run <image>              # Create and start container
docker start <container>        # Start stopped container
docker stop <container>         # Stop running container
docker restart <container>      # Restart container
docker rm <container>           # Remove container
docker logs <container>         # View logs
docker exec -it <container> sh  # Access container shell
```

### Cleanup Commands

```bash
docker system prune             # Remove unused data
docker container prune          # Remove stopped containers
docker image prune              # Remove unused images
docker volume prune             # Remove unused volumes
```

---

## Git Commands Reference

### Basic Workflow

```bash
git status                      # Check status
git add <file>                  # Stage file
git add .                       # Stage all changes
git commit -m "message"         # Commit changes
git push                        # Push to remote
git pull                        # Pull from remote
git log                         # View commit history
git diff                        # See changes
```

### Branching

```bash
git branch                      # List branches
git branch <name>               # Create branch
git checkout <name>             # Switch branch
git checkout -b <name>          # Create and switch
git merge <branch>              # Merge branch
```

---

## Troubleshooting

### Container won't start

```bash
# Check logs for errors
docker logs <container-name>

# Make sure port isn't already in use
# Windows: netstat -ano | findstr :5000
# Mac/Linux: lsof -i :5000
```

### Can't access localhost:5000

- Make sure container is running: `docker ps`
- Check port mapping: Should see `0.0.0.0:5000->5000/tcp`
- Try `127.0.0.1:5000` instead of `localhost:5000`

### Changes not appearing

- Rebuild the image: `docker build -t flask-app .`
- Make sure you stopped old container first
- Clear browser cache

### Railway deployment fails

- Check Railway logs in dashboard
- Verify Dockerfile builds locally first
- Make sure all files are committed and pushed

---

## Next Steps

Congratulations! You now understand Docker basics. Here are ideas to expand your learning:

### Easy Extensions

1. **Add more routes** to `app.py`
2. **Change the port** from 5000 to 8080
3. **Add environment variables** for configuration
4. **Create a custom 404 page**

### Intermediate

1. **Add a database** (SQLite or PostgreSQL)
2. **Use docker-compose** to run multiple containers
3. **Add environment-based configuration** (dev vs production)
4. **Implement simple API endpoints** (CRUD operations)

### Advanced

1. **Multi-stage Docker builds** (smaller images)
2. **Add CI/CD pipeline** with GitHub Actions
3. **Implement health checks** in Dockerfile
4. **Use Docker volumes** for persistent data
5. **Container orchestration** with Kubernetes

---

## Resources

- **Docker Documentation**: [https://docs.docker.com/](https://docs.docker.com/)
- **Flask Documentation**: [https://flask.palletsprojects.com/](https://flask.palletsprojects.com/)
- **Railway Documentation**: [https://docs.railway.app/](https://docs.railway.app/)
- **Git Documentation**: [https://git-scm.com/doc](https://git-scm.com/doc)

---

## Questions?

If something isn't working:
1. Check the logs: `docker logs <container-name>`
2. Verify files match the examples in this README
3. Rebuild from scratch: `docker build -t flask-app .`
4. Make sure Docker Desktop is running

Happy Dockerizing! 🐳
