# Use Ubuntu as the base image
FROM ubuntu:24.04

# Avoid interactive package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install application dependencies
RUN apt-get update && apt-get install -y \
    bash \
    fortune-mod \
    cowsay \
    netcat-openbsd \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Add games directory to PATH
ENV PATH="/usr/games:${PATH}"

# Set application directory
WORKDIR /app

# Copy Wisecow source code
COPY wisecow.sh .

# Make script executable
RUN chmod +x wisecow.sh

# Application listening port
EXPOSE 4499

# Start application
CMD ["./wisecow.sh"]
