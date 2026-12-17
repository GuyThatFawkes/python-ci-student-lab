# Use Python base image
FROM python:3.10-slim

# Set working directory
WORKDIR /app

# Install dependencies first so Docker caches this layer unless requirements.txt changes
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copy project files
COPY . /app

# Expose default Flask port
EXPOSE 5000

# Run the app
CMD ["python", "app.py"]
