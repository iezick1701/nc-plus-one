#!/bin/bash

set -e

# Update package index
apt-get update -y

# Install required software
apt-get install -y python3 python3-pip python3-venv git

# Clone application
cd /home/ubuntu

git clone https://github.com/iezick1701/NC-Plus-One.git nc-plus-one

cd nc-plus-one

# Create virtual environment
python3 -m venv .venv

source .venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Start FastAPI application
nohup uvicorn main:app --host 0.0.0.0 --port 8000 > /var/log/nc-plus-one.log 2>&1 &