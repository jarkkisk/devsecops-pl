# Match the Python version used by the unit-test job.
FROM python:3.11-slim
LABEL authors="thorv"

# Avoid bytecode files and send Python output directly to container logs.
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Install Debian security updates that are newer than the base image.
RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
# Install dependencies first so source changes can reuse this Docker layer.
COPY requirements.txt .
# Remove packaging tools that are not needed at runtime (reduces vulnerable packages in the image).
RUN pip install --no-cache-dir -r requirements.txt \
    && pip uninstall -y setuptools wheel

# Copy the Flask application and run it without root privileges.
COPY --chown=10001:10001 src/ ./src/
USER 10001:10001

# Gunicorn serves HTTP on this port, independently of Flask's development settings.
EXPOSE 8080
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--worker-tmp-dir", "/tmp", "src.app:app"]
