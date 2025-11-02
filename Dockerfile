# ============================================
# DOCKERFILE - Instructions for Building Your Container Image
# ============================================
# Think of this as a recipe that tells Docker how to create your application environment

# STEP 1: Choose a Base Image
# ---------------------------
# This is like choosing what operating system and pre-installed software to start with
# We're using Python 3.11 on Alpine Linux (a very small, efficient Linux distribution)
# "alpine" makes our final image much smaller - good for faster deployments!
FROM python:3.11-alpine

# STEP 2: Set Metadata
# --------------------
# These labels help document who maintains this image
LABEL maintainer="your-email@example.com"
LABEL description="Simple Flask web server for learning Docker"

# STEP 3: Set Working Directory
# -----------------------------
# This creates a folder inside the container and sets it as the current directory
# All subsequent commands will run from here
# Think of it like "cd /app" but it also creates the folder if it doesn't exist
WORKDIR /app

# STEP 4: Copy Dependency Files First
# ------------------------------------
# We copy requirements.txt BEFORE copying all code
# Why? Docker caches each step (called a "layer")
# If requirements.txt doesn't change, Docker reuses the cached "pip install" step
# This makes rebuilds MUCH faster when you only change code!
COPY requirements.txt .

# STEP 5: Install Python Dependencies
# ------------------------------------
# --no-cache-dir prevents pip from saving downloaded packages (saves space)
# --upgrade pip ensures we have the latest pip version
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# STEP 6: Copy Application Code
# ------------------------------
# Now we copy the rest of our application files
# The "." means "current directory on your computer"
# The second "." means "current directory in the container" (which is /app)
COPY . .

# STEP 7: Expose the Port
# ------------------------
# This documents which port the application listens on
# Railway and other platforms use this information
# Note: EXPOSE doesn't actually publish the port - it's documentation
# The actual port binding happens when you "docker run"
EXPOSE 5000

# STEP 8: Set Environment Variables
# ----------------------------------
# PYTHONUNBUFFERED=1 makes Python print output immediately
# This is important for seeing logs in Docker
ENV PYTHONUNBUFFERED=1

# STEP 9: Define the Startup Command
# -----------------------------------
# This is what runs when the container starts
# We use Gunicorn (a production server) instead of Flask's dev server
# - "app:app" means: from file "app.py", use the variable "app"
# - "--bind 0.0.0.0:5000" makes the server accessible from outside the container
# - "--workers 2" creates 2 worker processes to handle requests
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "--workers", "2", "app:app"]

# ============================================
# DOCKER CONCEPTS EXPLAINED
# ============================================
#
# IMAGE vs CONTAINER:
# - Image: A blueprint/template (like a class in programming)
# - Container: A running instance of an image (like an object)
# - You build an image once, then run many containers from it
#
# LAYERS:
# - Each instruction (FROM, RUN, COPY, etc.) creates a new layer
# - Layers are cached - unchanged layers are reused in rebuilds
# - This is why we copy requirements.txt separately from code
#
# .dockerignore:
# - Like .gitignore, but for Docker
# - Prevents copying unnecessary files into the image
# - Makes builds faster and images smaller
