#!/bin/bash
# Initialize standard failure fallback values
echo "0.0" > /logs/verifier/reward.txt

# Run robust python validation checks emitting standardized CTRF files and test logs
pytest --ctrf /logs/verifier/ctrf.json /tests/test_validation.py -v > /logs/verifier/test-console-output.txt 2>&1
TEST_EXIT_CODE=$?

# Analyze validation suite return boundaries 
if [ $TEST_EXIT_CODE -eq 0 ]; then
    echo "1.0" > /logs/verifier/reward.txt
    exit 0
else
    echo "0.0" > /logs/verifier/reward.txt
    exit 0
fi
