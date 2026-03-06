FROM python:3.9-slim

WORKDIR /app

COPY . .

RUN pip install poetry
RUN poetry install --no-root --no-interaction

EXPOSE 8000

CMD ["poetry", "run", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]