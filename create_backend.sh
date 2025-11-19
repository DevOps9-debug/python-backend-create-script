#!/bin/bash

echo "=== Python Backend Project Generator (Professional) ==="

read -p "Enter project name: " PROJECT_NAME

if [ -z "$PROJECT_NAME" ]; then
    echo "Invalid project name."
    exit 1
fi

read -p "Confirm '$PROJECT_NAME'? (y/n): " CONFIRM

if [ "$CONFIRM" != "y" ]; then
    echo "Cancelled."
    exit 0
fi

mkdir -p $PROJECT_NAME
BASE=$PROJECT_NAME

# -------------------------------------------------------------------
# Create directory structure
# -------------------------------------------------------------------
mkdir -p $BASE/src/api/routes
mkdir -p $BASE/src/api/models
mkdir -p $BASE/src/api/controllers
mkdir -p $BASE/src/core
mkdir -p $BASE/src/services
mkdir -p $BASE/tests
mkdir -p $BASE/config

# -------------------------------------------------------------------
# Create files
# -------------------------------------------------------------------
touch $BASE/src/api/routes/__init__.py
touch $BASE/src/api/models/__init__.py
touch $BASE/src/api/controllers/__init__.py
touch $BASE/src/core/__init__.py
touch $BASE/src/services/__init__.py
touch $BASE/src/__init__.py
touch $BASE/tests/__init__.py

# main.py
cat << 'EOF' > $BASE/src/main.py
from fastapi import FastAPI

app = FastAPI()

@app.get("/health")
def health_check():
    return {"status": "ok"}
EOF

# config
cat << 'EOF' > $BASE/config/settings.yaml
debug: true
EOF

# simple test
cat << 'EOF' > $BASE/tests/test_health.py
def test_health():
    assert True
EOF

# requirements.txt
cat << 'EOF' > $BASE/requirements.txt
fastapi
uvicorn
pydantic
python-dotenv
EOF

# Dockerfile
cat << 'EOF' > $BASE/Dockerfile
FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .
CMD ["uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8000"]
EOF

echo ""
echo "Project '$PROJECT_NAME' created successfully."
echo ""
echo "Run the backend in dev mode:"
echo "cd $PROJECT_NAME && uvicorn src.main:app --reload"
