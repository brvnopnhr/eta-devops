FROM python:3.13-slim
WORKDIR /app
COPY app.py .
RUN pip install flask prometheus_client flask-cors
CMD ["python", "app.py"]
