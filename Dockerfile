# Use a small image with Python already installed; the demo needs no extra packages.
FROM python:3.13-slim
LABEL authors="thorv"

# Avoid bytecode files and send Python output directly to container logs.
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app
# Copy only the demo and assign ownership to the user that will run it.
COPY --chown=10001:10001 app.py .

# Run without root privileges. The demo prints a message and then exits.
USER 10001:10001
CMD ["python", "app.py"]
