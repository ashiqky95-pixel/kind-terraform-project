# Use an official Python runtime as a parent image
FROM python:3.9-slim

# Set the working directory in the container
WORKDIR /app

# Copy the dependencies file
COPY requirements.txt .

# Install the dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY app.py .

# Make port 8080 available to the world outside this container
EXPOSE 8080

# Define environment variable
ENV GREETING="Hi"

# Run app.py when the container launches
CMD ["python", "app.py"]
