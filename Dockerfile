# Use official Python base image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy requirements and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy all files
COPY . .

# Expose Streamlit port
EXPOSE 10000

# Set environment variable for Streamlit
ENV STREAMLIT_SERVER_PORT=10000

# Run Streamlit app
CMD streamlit run chatbot.py --server.port=$PORT --server.address=0.0.0.0
