#!/bin/bash
# Download Vulnerable Python Wheel Files for Signature-Based SCA Testing
# DO NOT USE THESE IN PRODUCTION!

set -e

WHEELS_DIR="$(dirname "$0")/wheels"
mkdir -p "$WHEELS_DIR"

echo "Downloading vulnerable Python wheel files..."

# ============================================
# CRITICAL VULNERABILITIES
# ============================================

# PyYAML 5.3.1 - CVE-2020-14343 (Arbitrary code execution)
echo "Downloading PyYAML 5.3.1..."
pip download PyYAML==5.3.1 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# Pillow 8.2.0 - CVE-2021-34552 (Buffer overflow RCE)
echo "Downloading Pillow 8.2.0..."
pip download Pillow==8.2.0 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# lxml 4.6.2 - CVE-2021-28957 (XSS vulnerability)
echo "Downloading lxml 4.6.2..."
pip download lxml==4.6.2 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# cryptography 3.3.1 - CVE-2020-36242 (Memory corruption)
echo "Downloading cryptography 3.3.1..."
pip download cryptography==3.3.1 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# paramiko 2.7.1 - CVE-2022-24302 (Race condition)
echo "Downloading paramiko 2.7.1..."
pip download paramiko==2.7.1 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# ============================================
# HIGH SEVERITY VULNERABILITIES
# ============================================

# urllib3 1.25.8 - CVE-2021-33503 (ReDoS)
echo "Downloading urllib3 1.25.8..."
pip download urllib3==1.25.8 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# Django 2.2.18 - CVE-2021-28658 (Directory traversal)
echo "Downloading Django 2.2.18..."
pip download Django==2.2.18 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# Flask 1.1.2 - Before security patches
echo "Downloading Flask 1.1.2..."
pip download Flask==1.1.2 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# Werkzeug 1.0.1 - CVE-2020-28724 (Open redirect)
echo "Downloading Werkzeug 1.0.1..."
pip download Werkzeug==1.0.1 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# Jinja2 2.11.2 - CVE-2020-28493 (ReDoS)
echo "Downloading Jinja2 2.11.2..."
pip download Jinja2==2.11.2 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# aiohttp 3.7.3 - CVE-2021-21330 (Open redirect)
echo "Downloading aiohttp 3.7.3..."
pip download aiohttp==3.7.3 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# ============================================
# SERIALIZATION VULNERABILITIES
# ============================================

# jsonpickle 1.4.1 - Arbitrary code execution
echo "Downloading jsonpickle 1.4.1..."
pip download jsonpickle==1.4.1 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# dill 0.3.3 - CVE-2022-4566 (Code execution)
echo "Downloading dill 0.3.3..."
pip download dill==0.3.3 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# ============================================
# DATA PROCESSING VULNERABILITIES
# ============================================

# numpy 1.19.4 - CVE-2021-33430 (Buffer overflow)
echo "Downloading numpy 1.19.4..."
pip download numpy==1.19.4 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# pandas 1.1.5 - Before security fixes
echo "Downloading pandas 1.1.5..."
pip download pandas==1.1.5 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# ============================================
# AUTHENTICATION VULNERABILITIES
# ============================================

# PyJWT 1.7.1 - CVE-2022-29217 (Algorithm confusion)
echo "Downloading PyJWT 1.7.1..."
pip download PyJWT==1.7.1 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# ============================================
# NETWORK/HTTP VULNERABILITIES
# ============================================

# Twisted 20.3.0 - CVE-2020-10108, CVE-2020-10109
echo "Downloading Twisted 20.3.0..."
pip download Twisted==20.3.0 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# requests 2.25.0 - Before security updates
echo "Downloading requests 2.25.0..."
pip download requests==2.25.0 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# ============================================
# XSS/HTML VULNERABILITIES
# ============================================

# bleach 3.2.1 - CVE-2021-23980 (Mutation XSS)
echo "Downloading bleach 3.2.1..."
pip download bleach==3.2.1 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# ============================================
# FILE PROCESSING VULNERABILITIES
# ============================================

# reportlab 3.5.55 - CVE-2020-28463 (SSRF)
echo "Downloading reportlab 3.5.55..."
pip download reportlab==3.5.55 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

# python-docx 0.8.10 - XXE in DOCX parsing
echo "Downloading python-docx 0.8.10..."
pip download python-docx==0.8.10 --no-deps -d "$WHEELS_DIR" 2>/dev/null || echo "  (may need source build)"

echo ""
echo "✓ Downloaded vulnerable Python wheel files to $WHEELS_DIR"
echo ""
echo "WARNING: These files contain known vulnerabilities and should only be used for testing!"
ls -la "$WHEELS_DIR"
