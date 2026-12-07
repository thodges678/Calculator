FROM docker.io/library/python:3.14-slim
WORKDIR /app
COPY calculator.py .
COPY batch_calculator.py .
COPY batch_runner.py .
COPY data/ ./data/
ENTRYPOINT ["python", "batch_runner.py"]
CMD ["data/normal.csv", "results/results.csv"]
