FROM ubuntu:22.04

# Prevent interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

# Update system and install useful Linux tools
RUN apt-get update && apt-get install -y \
    nano \
    vim \
    curl \
    wget \
    net-tools \
    iputils-ping \
    sudo \
    tree \
    htop \
    man-db \
    && rm -rf /var/lib/apt/lists/*

# Create a normal user (good Linux practice)
RUN useradd -m linuxuser && echo "linuxuser:linux" | chpasswd && adduser linuxuser sudo
