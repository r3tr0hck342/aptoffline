FROM ubuntu:22.04

# Install required packages
RUN apt-get update && apt-get install -y \
    apt-mirror \
    apache2 \
    && rm -rf /var/lib/apt/lists/*

# Copy a custom mirror.list (directories will be created via host volume)
COPY mirror.list /etc/apt/mirror.list

# Expose port for Apache
EXPOSE 80

# Start Apache and run apt-mirror periodically (in JSON array format for signal handling)
CMD ["sh", "-c", "service apache2 start && while true; do apt-mirror; sleep 86400; done"]
