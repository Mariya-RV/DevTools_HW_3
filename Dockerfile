FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app/ .

RUN mkdir -p /data && chown 10001:10001 /data

ENV HOST=0.0.0.0
ENV PORT=8080
ENV DATA_DIR=/data
ENV PYTHONUNBUFFERED=1

USER 10001:10001

EXPOSE 8080

CMD ["python3", "server.py"]