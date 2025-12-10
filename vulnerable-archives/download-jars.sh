#!/bin/bash
# Download Vulnerable JAR Files for Signature-Based SCA Testing
# DO NOT USE THESE IN PRODUCTION!

set -e

JARS_DIR="$(dirname "$0")/jars"
mkdir -p "$JARS_DIR"

echo "Downloading vulnerable JAR files..."

# ============================================
# CRITICAL VULNERABILITIES
# ============================================

# Log4j 2.14.1 - CVE-2021-44228 (Log4Shell - CVSS 10.0)
echo "Downloading log4j-core 2.14.1..."
curl -sL "https://repo1.maven.org/maven2/org/apache/logging/log4j/log4j-core/2.14.1/log4j-core-2.14.1.jar" -o "$JARS_DIR/log4j-core-2.14.1.jar"

echo "Downloading log4j-api 2.14.1..."
curl -sL "https://repo1.maven.org/maven2/org/apache/logging/log4j/log4j-api/2.14.1/log4j-api-2.14.1.jar" -o "$JARS_DIR/log4j-api-2.14.1.jar"

# Spring Core 5.3.17 - CVE-2022-22965 (Spring4Shell - CVSS 9.8)
echo "Downloading spring-core 5.3.17..."
curl -sL "https://repo1.maven.org/maven2/org/springframework/spring-core/5.3.17/spring-core-5.3.17.jar" -o "$JARS_DIR/spring-core-5.3.17.jar"

echo "Downloading spring-beans 5.3.17..."
curl -sL "https://repo1.maven.org/maven2/org/springframework/spring-beans/5.3.17/spring-beans-5.3.17.jar" -o "$JARS_DIR/spring-beans-5.3.17.jar"

# Jackson Databind 2.9.10 - Multiple RCE CVEs
echo "Downloading jackson-databind 2.9.10..."
curl -sL "https://repo1.maven.org/maven2/com/fasterxml/jackson/core/jackson-databind/2.9.10/jackson-databind-2.9.10.jar" -o "$JARS_DIR/jackson-databind-2.9.10.jar"

# Apache Commons Text 1.9 - CVE-2022-42889 (Text4Shell - CVSS 9.8)
echo "Downloading commons-text 1.9..."
curl -sL "https://repo1.maven.org/maven2/org/apache/commons/commons-text/1.9/commons-text-1.9.jar" -o "$JARS_DIR/commons-text-1.9.jar"

# ============================================
# HIGH SEVERITY VULNERABILITIES
# ============================================

# SnakeYAML 1.30 - CVE-2022-1471 (RCE via deserialization)
echo "Downloading snakeyaml 1.30..."
curl -sL "https://repo1.maven.org/maven2/org/yaml/snakeyaml/1.30/snakeyaml-1.30.jar" -o "$JARS_DIR/snakeyaml-1.30.jar"

# XStream 1.4.13 - CVE-2020-26217 (RCE)
echo "Downloading xstream 1.4.13..."
curl -sL "https://repo1.maven.org/maven2/com/thoughtworks/xstream/xstream/1.4.13/xstream-1.4.13.jar" -o "$JARS_DIR/xstream-1.4.13.jar"

# Commons Collections 3.2.1 - CVE-2015-7501 (RCE via deserialization)
echo "Downloading commons-collections 3.2.1..."
curl -sL "https://repo1.maven.org/maven2/commons-collections/commons-collections/3.2.1/commons-collections-3.2.1.jar" -o "$JARS_DIR/commons-collections-3.2.1.jar"

# H2 Database 1.4.200 - CVE-2021-42392 (RCE via JNDI)
echo "Downloading h2 1.4.200..."
curl -sL "https://repo1.maven.org/maven2/com/h2database/h2/1.4.200/h2-1.4.200.jar" -o "$JARS_DIR/h2-1.4.200.jar"

# Logback 1.2.7 - CVE-2021-42550 (RCE)
echo "Downloading logback-core 1.2.7..."
curl -sL "https://repo1.maven.org/maven2/ch/qos/logback/logback-core/1.2.7/logback-core-1.2.7.jar" -o "$JARS_DIR/logback-core-1.2.7.jar"

echo "Downloading logback-classic 1.2.7..."
curl -sL "https://repo1.maven.org/maven2/ch/qos/logback/logback-classic/1.2.7/logback-classic-1.2.7.jar" -o "$JARS_DIR/logback-classic-1.2.7.jar"

# ============================================
# STRUTS VULNERABILITIES (Historical)
# ============================================

# Struts2 2.5.26 - Multiple CVEs
echo "Downloading struts2-core 2.5.26..."
curl -sL "https://repo1.maven.org/maven2/org/apache/struts/struts2-core/2.5.26/struts2-core-2.5.26.jar" -o "$JARS_DIR/struts2-core-2.5.26.jar"

# ============================================
# CRYPTO VULNERABILITIES
# ============================================

# Bouncy Castle 1.66 - CVE-2020-26939
echo "Downloading bcprov-jdk15on 1.66..."
curl -sL "https://repo1.maven.org/maven2/org/bouncycastle/bcprov-jdk15on/1.66/bcprov-jdk15on-1.66.jar" -o "$JARS_DIR/bcprov-jdk15on-1.66.jar"

# ============================================
# HTTP/WEB VULNERABILITIES
# ============================================

# Apache HttpClient 4.5.12
echo "Downloading httpclient 4.5.12..."
curl -sL "https://repo1.maven.org/maven2/org/apache/httpcomponents/httpclient/4.5.12/httpclient-4.5.12.jar" -o "$JARS_DIR/httpclient-4.5.12.jar"

# Apache Tomcat 9.0.37 - CVE-2020-13935
echo "Downloading tomcat-websocket 9.0.37..."
curl -sL "https://repo1.maven.org/maven2/org/apache/tomcat/tomcat-websocket/9.0.37/tomcat-websocket-9.0.37.jar" -o "$JARS_DIR/tomcat-websocket-9.0.37.jar"

# ============================================
# ADDITIONAL VULNERABLE JARS
# ============================================

# Apache POI 4.1.2 - XXE vulnerabilities
echo "Downloading poi 4.1.2..."
curl -sL "https://repo1.maven.org/maven2/org/apache/poi/poi/4.1.2/poi-4.1.2.jar" -o "$JARS_DIR/poi-4.1.2.jar"

# Velocity 1.7 - Template injection
echo "Downloading velocity 1.7..."
curl -sL "https://repo1.maven.org/maven2/org/apache/velocity/velocity/1.7/velocity-1.7.jar" -o "$JARS_DIR/velocity-1.7.jar"

# Freemarker 2.3.29 - Template injection
echo "Downloading freemarker 2.3.29..."
curl -sL "https://repo1.maven.org/maven2/org/freemarker/freemarker/2.3.29/freemarker-2.3.29.jar" -o "$JARS_DIR/freemarker-2.3.29.jar"

# JDOM2 2.0.6 - CVE-2021-33813 (XXE)
echo "Downloading jdom2 2.0.6..."
curl -sL "https://repo1.maven.org/maven2/org/jdom/jdom2/2.0.6/jdom2-2.0.6.jar" -o "$JARS_DIR/jdom2-2.0.6.jar"

# Groovy 2.4.21 - CVE-2020-17521
echo "Downloading groovy 2.4.21..."
curl -sL "https://repo1.maven.org/maven2/org/codehaus/groovy/groovy/2.4.21/groovy-2.4.21.jar" -o "$JARS_DIR/groovy-2.4.21.jar"

# Fastjson 1.2.68 - CVE-2020-26235 (RCE)
echo "Downloading fastjson 1.2.68..."
curl -sL "https://repo1.maven.org/maven2/com/alibaba/fastjson/1.2.68/fastjson-1.2.68.jar" -o "$JARS_DIR/fastjson-1.2.68.jar"

echo ""
echo "✓ Downloaded vulnerable JAR files to $JARS_DIR"
echo ""
echo "WARNING: These files contain known vulnerabilities and should only be used for testing!"
ls -la "$JARS_DIR"
