FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir torch --index-url https://download.pytorch.org/whl/cpu
RUN pip install --no-cache-dir -r requirements.txt
COPY src ./src
COPY data ./data
COPY widget ./widget
ENV PYTHONPATH=src
EXPOSE 8000
CMD ["uvicorn", "askz.api:app", "--host", "0.0.0.0", "--port", "8000"]
