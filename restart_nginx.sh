#!/bin/bash
# Restarts Nginx and reports its status.
sudo systemctl restart nginx
sudo systemctl is-active nginx
