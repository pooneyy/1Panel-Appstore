#!/bin/bash

# Generated from official installation evidence:
# - https://github.com/hindsightai/hindsight/blob/main/docker/standalone/Dockerfile
# - https://github.com/hindsightai/hindsight/blob/main/docker/standalone/start-all.sh
# - https://github.com/hindsightai/hindsight/blob/main/hindsight-docs/docs/developer/installation.md

# Adjust host-mounted data directory permissions for the container runtime user.
mkdir -p data
chown -R 1000:1000 data
