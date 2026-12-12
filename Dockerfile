# FROM python:latest

# WORKDIR /app

# COPY requirements.txt .

# RUN pip install -r requirements.txt

# COPY app.py .

# CMD ["python", "app.py"]



# FROM python:3.11-slim

# WORKDIR /app

# ENV PYTHONDONTWRITEBYTECODE=1 \
# PYTHONUNBUFFERED=1 \
# PORT=8080 \
# GREETING="Hello from Docker" \
# FEATURE_X=off

# COPY requirements.txt .

# RUN pip install --no-cache-dir -r requirements.txt

# COPY . .

# EXPOSE 8080

# CMD ["python", "app.py"]


# ------- Build Stage -------#

FROM python:3.15-slim AS builder

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

# -------- Runtime Stage -----#

FROM python:3.15-slim

WORKDIR /app

# ENV PYTHONDONTWRITEBYTECODE=1 \
# PYTHONUNBUFFERED=1 \
# PORT=8080 \
# GREETING="Hello from Docker" \
# FEATURE_X=off

COPY --from=builder /install /usr/local

COPY . .

EXPOSE 5000

CMD ["python", "app.py"]
