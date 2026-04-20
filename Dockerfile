FROM python:3.11.9-slim

WORKDIR /app

# Install system dependencies needed for scientific Python packages
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    gcc \
    g++ \
    libatlas-base-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy Pipfile and Pipfile.lock first
COPY ["Pipfile", "Pipfile.lock", "./"]

# Install pipenv + dependencies into system
RUN pip install --no-cache-dir pipenv \
    && pipenv install --deploy --system

# Copy the rest of the project files
COPY . /app

EXPOSE 9696

ENTRYPOINT ["waitress-serve", "--listen=0.0.0.0:9696", "predict:app"]
