#!/bin/bash

echo "Generating CPU load for dashboard testing..."

stress --cpu 4 --timeout 60

echo "Dashboard test completed"
