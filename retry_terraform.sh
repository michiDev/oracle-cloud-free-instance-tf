#!/bin/bash

# Script to retry terraform apply every 2 minutes until it succeeds
# Usage: ./retry_terraform.sh

echo "Starting Terraform retry script..."
echo "Will attempt to create OCI instance every 2 minutes until successful"
echo "Press Ctrl+C to stop"
echo "----------------------------------------"

attempt=1

while true; do
    echo "Attempt #$attempt at $(date)"
    
    # Run terraform apply with auto-approve
    if terraform apply -auto-approve; then
        echo "SUCCESS! Terraform apply completed successfully at $(date)"
        echo "Your OCI instance has been created!"
        echo ""
        echo "Instance details:"
        terraform output
        break
    else
        echo "Failed attempt #$attempt at $(date)"
        echo "Waiting 2 minutes before next attempt..."
        echo "----------------------------------------"
        sleep 120
        ((attempt++))
    fi
done