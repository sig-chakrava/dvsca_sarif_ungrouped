# Vulnerable Archives Directory

This directory contains vulnerable binary files, archives, and packages for signature-based SCA scanning testing.

## Directory Structure

```
vulnerable-archives/
├── jars/           # Vulnerable Java JAR files
├── wheels/         # Vulnerable Python wheel (.whl) files
├── tarballs/       # Vulnerable tar.gz archives
├── zips/           # Vulnerable zip archives
└── README.md       # This file
```

## How to Populate These Directories

### JAR Files (Java)

Download vulnerable versions of popular libraries:

```bash
# Log4j 2.14.1 (CVE-2021-44228 - Log4Shell)
wget https://repo1.maven.org/maven2/org/apache/logging/log4j/log4j-core/2.14.1/log4j-core-2.14.1.jar -O jars/log4j-core-2.14.1.jar

# Jackson Databind 2.9.10 (Multiple CVEs)
wget https://repo1.maven.org/maven2/com/fasterxml/jackson/core/jackson-databind/2.9.10/jackson-databind-2.9.10.jar -O jars/jackson-databind-2.9.10.jar

# Commons Collections 3.2.1 (CVE-2015-7501)
wget https://repo1.maven.org/maven2/commons-collections/commons-collections/3.2.1/commons-collections-3.2.1.jar -O jars/commons-collections-3.2.1.jar

# XStream 1.4.13 (CVE-2020-26217)
wget https://repo1.maven.org/maven2/com/thoughtworks/xstream/xstream/1.4.13/xstream-1.4.13.jar -O jars/xstream-1.4.13.jar

# Spring Core 5.3.17 (CVE-2022-22965 - Spring4Shell)
wget https://repo1.maven.org/maven2/org/springframework/spring-core/5.3.17/spring-core-5.3.17.jar -O jars/spring-core-5.3.17.jar

# SnakeYAML 1.30 (CVE-2022-1471)
wget https://repo1.maven.org/maven2/org/yaml/snakeyaml/1.30/snakeyaml-1.30.jar -O jars/snakeyaml-1.30.jar

# Apache Commons Text 1.9 (CVE-2022-42889)
wget https://repo1.maven.org/maven2/org/apache/commons/commons-text/1.9/commons-text-1.9.jar -O jars/commons-text-1.9.jar

# H2 Database 1.4.200 (CVE-2021-42392)
wget https://repo1.maven.org/maven2/com/h2database/h2/1.4.200/h2-1.4.200.jar -O jars/h2-1.4.200.jar

# Struts2 2.5.26 (Multiple CVEs)
wget https://repo1.maven.org/maven2/org/apache/struts/struts2-core/2.5.26/struts2-core-2.5.26.jar -O jars/struts2-core-2.5.26.jar

# Bouncy Castle 1.66 (CVE-2020-26939)
wget https://repo1.maven.org/maven2/org/bouncycastle/bcprov-jdk15on/1.66/bcprov-jdk15on-1.66.jar -O jars/bcprov-jdk15on-1.66.jar
```

### Python Wheels (.whl files)

Download vulnerable Python packages:

```bash
# Pillow 8.2.0 (CVE-2021-34552)
pip download Pillow==8.2.0 --no-deps -d wheels/

# PyYAML 5.3.1 (CVE-2020-14343)
pip download PyYAML==5.3.1 --no-deps -d wheels/

# cryptography 3.3.1 (CVE-2020-36242)
pip download cryptography==3.3.1 --no-deps -d wheels/

# urllib3 1.25.8 (CVE-2021-33503)
pip download urllib3==1.25.8 --no-deps -d wheels/

# lxml 4.6.2 (CVE-2021-28957)
pip download lxml==4.6.2 --no-deps -d wheels/

# Django 2.2.18 (CVE-2021-28658)
pip download Django==2.2.18 --no-deps -d wheels/

# Jinja2 2.11.2 (CVE-2020-28493)
pip download Jinja2==2.11.2 --no-deps -d wheels/

# Twisted 20.3.0 (Multiple CVEs)
pip download Twisted==20.3.0 --no-deps -d wheels/

# numpy 1.19.4 (CVE-2021-33430)
pip download numpy==1.19.4 --no-deps -d wheels/

# aiohttp 3.7.3 (CVE-2021-21330)
pip download aiohttp==3.7.3 --no-deps -d wheels/
```

### Tar.gz Archives

Download source distributions:

```bash
# Node.js vulnerable packages
npm pack lodash@4.17.11
npm pack axios@0.21.1
npm pack minimist@1.2.5
mv *.tgz tarballs/

# Ruby gems as tar.gz
gem fetch rails -v 6.0.3.6
gem fetch nokogiri -v 1.11.7
mv *.gem tarballs/
```

### Zip Archives

Create zip files with vulnerable contents:

```bash
# Create a zip with vulnerable node_modules
zip -r zips/vulnerable-node-modules.zip node_modules/

# Create a zip with vulnerable Python packages
zip -r zips/vulnerable-python-packages.zip venv/lib/python3.8/site-packages/
```

## Signature-Based Detection

SCA tools use signature-based detection to identify:

1. **File Hashes**: SHA-1/SHA-256 hashes of known vulnerable files
2. **Version Patterns**: Regex patterns in file names and metadata
3. **Binary Fingerprints**: Unique byte sequences in compiled code
4. **Manifest Analysis**: Package metadata in JAR/WHL manifests

## Match Types for Testing

This directory enables testing of various SCA match types:

| Match Type | Description | Example |
|------------|-------------|---------|
| **Exact Match** | SHA hash matches known vulnerable file | log4j-core-2.14.1.jar |
| **Version Range** | Version falls within vulnerable range | jackson-databind 2.9.x |
| **Partial Match** | Modified file with vulnerable code | Repackaged JARs |
| **Transitive** | Vulnerable dependency of dependency | Shaded JARs |
| **Signature Scan** | Binary fingerprint detection | Compiled classes |

## Important Notes

- These files are for **testing purposes only**
- Do NOT deploy or execute these files in production
- Some SCA tools may quarantine or flag these files
- Consider running in an isolated/sandboxed environment
