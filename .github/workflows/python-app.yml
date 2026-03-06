name: Python Application CI

on:
  push:
    branches: ["main"]

jobs:
  build-and-test:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout repository
        uses: actions/checkout@v3

      - name: Set up Python
        uses: actions/setup-python@v4
        with:
          python-version: "3.9"

      - name: Install Poetry
        run: pip install poetry

      - name: Install dependencies
        run: poetry install --no-root --no-interaction

      - name: Run tests
        run: PYTHONPATH=. poetry run pytest -vv

      - name: Build Docker image
        run: docker build -t fastapi-app:latest .

      - name: Run Docker container
        run: docker run -d -p 8000:8000 fastapi-app:latest