# Parse Access Log to Structural JSON Report

Your task is to parse the web server access log file located at `/workspace/access.log` and generate a clean, consolidated JSON summary report.

### Success Criteria:
1. **Output File Location**: Save the final output precisely to `/workspace/report.json`.
2. **JSON Metrics Structure**: The JSON object must contain the following keys exactly:
   - `total_requests` (integer): Total count of all lines processed.
   - `status_codes` (object): A key-value mapping of each HTTP response code encountered (e.g., "200", "404") to its respective integer occurrences.
   - `unique_ips_count` (integer): A count representing the absolute unique client IP addresses found in the log file.
3. **Format Integrity**: Ensure your output contains standard, valid minified or formatted JSON without extra trailing text or shell strings.
