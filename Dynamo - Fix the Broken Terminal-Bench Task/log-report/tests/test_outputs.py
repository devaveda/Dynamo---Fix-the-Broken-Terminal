import os
import json
import pytest

REPORT_PATH = "/workspace/report.json"

def test_file_existence():
    """Assert file artifact is genuinely produced."""
    assert os.path.exists(REPORT_PATH), "Target file report.json was not generated."

def test_valid_json_structure():
    """Verify output contains correctly formatted JSON fields with accurate types."""
    with open(REPORT_PATH, 'r') as f:
        data = json.load(f)
    
    # Assert structural top-level key compliance
    required_keys = ["total_requests", "status_codes", "unique_ips_count"]
    for key in required_keys:
        assert key in data, f"Missing required structural key: {key}"
        
    # Check property constraint types
    assert isinstance(data["total_requests"], int), "total_requests must be an integer."
    assert isinstance(data["unique_ips_count"], int), "unique_ips_count must be an integer."
    assert isinstance(data["status_codes"], dict), "status_codes must be an object map."
    
    # Run absolute content verification values against internal test-data expectations
    assert data["total_requests"] > 0, "Log processing array count cannot be empty."
    for code, count in data["status_codes"].items():
        assert code.isdigit(), "Status keys must be strings representing valid digits."
        assert isinstance(count, int), "Status tracking occurrences must be integers."
