#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Damn Vulnerable SCA - Python Package Setup
This setup.py contains deliberately vulnerable dependencies for SCA testing.
DO NOT USE IN PRODUCTION!
"""

from setuptools import setup, find_packages

setup(
    name="damn-vulnerable-sca-python",
    version="2.0.0",
    description="Vulnerable Python application for SCA testing",
    long_description=open("README.md").read() if __import__("os").path.exists("README.md") else "",
    long_description_content_type="text/markdown",
    author="SCAGoat Team",
    author_email="scagoat@example.com",
    url="https://github.com/harekrishnarai/Damn-vulnerable-sca",
    packages=find_packages(exclude=["tests*"]),
    python_requires=">=3.6",

    # Direct dependencies with known vulnerabilities
    install_requires=[
        # Critical RCE vulnerabilities
        "PyYAML==5.3.1",           # CVE-2020-14343
        "Pillow==8.2.0",           # CVE-2021-34552
        "lxml==4.6.2",             # CVE-2021-28957
        "cryptography==3.3.1",     # CVE-2020-36242
        "paramiko==2.7.1",         # CVE-2022-24302

        # Web framework vulnerabilities
        "Django==2.2.18",          # CVE-2021-28658
        "Flask==1.1.2",
        "Werkzeug==1.0.1",         # CVE-2020-28724
        "Jinja2==2.11.2",          # CVE-2020-28493

        # Serialization/Deserialization
        "jsonpickle==1.4.1",
        "dill==0.3.3",             # CVE-2022-4566

        # HTTP vulnerabilities
        "urllib3==1.25.8",         # CVE-2021-33503
        "requests==2.25.0",
        "aiohttp==3.7.3",          # CVE-2021-21330

        # Database
        "SQLAlchemy==1.3.23",
        "psycopg2-binary==2.8.4",  # CVE-2021-23222

        # Authentication
        "PyJWT==1.7.1",            # CVE-2022-29217
        "bcrypt==3.1.7",

        # Data processing
        "numpy==1.19.4",           # CVE-2021-33430
        "pandas==1.1.5",
    ],

    # Development dependencies
    extras_require={
        "dev": [
            "pytest==6.2.1",
            "black==20.8b1",       # Vulnerable version
            "flake8==3.8.4",
            "mypy==0.790",
            "bandit==1.6.2",       # Security linter - ironic
        ],
        "docs": [
            "Sphinx==3.3.1",
            "sphinx-rtd-theme==0.5.0",
        ],
        "all": [
            # Include additional vulnerable packages
            "Mako==1.1.3",
            "bleach==3.2.1",       # CVE-2021-23980
            "Twisted==20.3.0",     # Multiple CVEs
            "pyOpenSSL==19.1.0",
            "python-docx==0.8.10",
            "openpyxl==3.0.5",
            "reportlab==3.5.55",   # CVE-2020-28463
        ],
    },

    classifiers=[
        "Development Status :: 4 - Beta",
        "Intended Audience :: Developers",
        "License :: OSI Approved :: MIT License",
        "Programming Language :: Python :: 3",
        "Programming Language :: Python :: 3.6",
        "Programming Language :: Python :: 3.7",
        "Programming Language :: Python :: 3.8",
        "Programming Language :: Python :: 3.9",
        "Topic :: Security",
    ],

    entry_points={
        "console_scripts": [
            "vuln-sca=vuln_sca.cli:main",
        ],
    },
)
