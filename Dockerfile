# Base image — start from Python
FROM python:3.11-slim

# Set working directory inside container
WORKDIR /app

# Copy app.py into the container
COPY app.py .

# Tell Docker which port the app uses
EXPOSE 8080

# Command to run when container starts
CMD ["python", "app.py"]
