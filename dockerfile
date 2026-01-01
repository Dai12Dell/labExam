FROM python:3.11-slim
RUN apt update -y
WORKDIR /file/
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY main.py .
COPY housing.csv .
CMD ["python","main.py"]
