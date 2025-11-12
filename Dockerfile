# Base image
FROM node:18-alpine

# Working directory inside container
WORKDIR /app

# Copy package files and install parcel globally
COPY package*.json ./
RUN npm install -g parcel

# Copy all files
COPY . .

# Expose the port
EXPOSE 1234

# Run parcel dev server
CMD ["parcel", "serve", "src/index.html", "--port", "1234", "--host", "0.0.0.0"]
