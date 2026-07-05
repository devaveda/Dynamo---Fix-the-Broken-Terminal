#!/usr/bin/env python3
import re
import json

LOG_PATH = "/workspace/access.log"
OUTPUT_PATH = "/workspace/report.json"

# Standard Common Log Format pattern mapping: IP ... "METHOD URL VERSION" STATUS
LOG_PATTERN = re.compile(r'^(\S+) .*? ".*?" (\d{3})')

def run_solution():
    total_requests = 0
    unique_ips = set()
    status_codes = {}

    try:
        with open(LOG_PATH, 'r') as f:
            for line in f:
                line = line.strip()
                if not line:
                    continue
                total_requests += 1
                match = LOG_PATTERN.match(line)
                if match:
                    ip, status = match.groups()
                    unique_ips.add(ip)
                    status_codes[status] = status_codes.get(status, 0) + 1
    except FileNotFoundError:
        pass

    report = {
        "total_requests": total_requests,
        "status_codes": status_codes,
        "unique_ips_count": len(unique_ips)
    }

    with open(OUTPUT_PATH, 'w') as out:
        json.dump(report, out, indent=2)

if __name__ == "__main__":
    run_solution()
