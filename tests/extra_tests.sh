#!/bin/bash

# Define colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "Running Extra Style and Concept Checks..."
echo "========================================="

# 1. Check if pthread_barrier is used
echo -n "Checking for pthread_barrier usage... "
if grep -r -q "pthread_barrier" src/; then
    echo -e "${RED}[FAIL] Found pthread_barrier${NC}"
else
    echo -e "${GREEN}[PASS] pthread_barrier not found in src/${NC}"
fi

echo -n "Checking for pthread_barrier usage (under some other form)... "
if grep -r -q "barrier" src/; then
    echo -e "${RED}[FAIL] Found pthread_barrier${NC}"
else
    echo -e "${GREEN}[PASS] pthread_barrier not found in src/${NC}"
fi

# 2. Check for signal operations (e.g., sigaction, kill, pthread_kill)
echo -n "Checking for signal handling code... "
if grep -E -r -q "\(|sigaction\(|pthread_kill\(|kill\(" src/; then
    echo -e "${RED}[FAIL] Found signal usage${NC}"
else
    echo -e "${GREEN}[PASS] No signal handling found in src/${NC}"
fi

# 3. Check for mutexes (optional but useful probably)
echo -n "Checking for pthread_mutex usage... "
if grep -r -q "pthread_mutex" src/; then
    echo -e "${GREEN}[PASS] Found pthread_mutex${NC}"
else
    echo -e "${RED}[FAIL] pthread_mutex not found in src/${NC}"
fi

echo "========================================="
echo "Checks completed."
