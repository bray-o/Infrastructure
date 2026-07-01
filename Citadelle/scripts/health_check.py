#!/usr/bin/env python3
"""
Citadelle — Health Check Script
Verifies all services are running and responding correctly.
"""

import sys
import requests
import psycopg2
import redis

# Configuration
SERVICES = {
    'app': ['http://159.89.120.49:8000/health/', 'http://159.89.120.50:8000/health/'],
    'nginx': ['http://159.89.120.49/', 'http://159.89.120.50/'],
    'postgresql': {'host': '159.89.120.45', 'port': 5432, 'dbname': 'mwendasoft'},
    'redis': {'host': '159.89.120.48', 'port': 6379},
}

passed = 0
failed = 0

print("🩺 Citadelle — Health Check\n")

# Check application servers
for url in SERVICES['app']:
    try:
        r = requests.get(url, timeout=5)
        if r.status_code == 200:
            print(f"   ✅ App: {url} — {r.status_code}")
            passed += 1
        else:
            print(f"   ❌ App: {url} — {r.status_code}")
            failed += 1
    except Exception as e:
        print(f"   ❌ App: {url} — {e}")
        failed += 1

# Check Nginx
for url in SERVICES['nginx']:
    try:
        r = requests.get(url, timeout=5)
        if r.status_code == 200:
            print(f"   ✅ Nginx: {url} — {r.status_code}")
            passed += 1
        else:
            print(f"   ❌ Nginx: {url} — {r.status_code}")
            failed += 1
    except Exception as e:
        print(f"   ❌ Nginx: {url} — {e}")
        failed += 1

# Check PostgreSQL
try:
    conn = psycopg2.connect(**SERVICES['postgresql'], connect_timeout=5)
    cur = conn.cursor()
    cur.execute("SELECT 1;")
    cur.close()
    conn.close()
    print(f"   ✅ PostgreSQL — Accepting connections")
    passed += 1
except Exception as e:
    print(f"   ❌ PostgreSQL — {e}")
    failed += 1

# Check Redis
try:
    r = redis.Redis(**SERVICES['redis'], socket_connect_timeout=5)
    r.ping()
    print(f"   ✅ Redis — PONG")
    passed += 1
except Exception as e:
    print(f"   ❌ Redis — {e}")
    failed += 1

print(f"\n📊 Results: {passed} passed, {failed} failed")
sys.exit(0 if failed == 0 else 1)