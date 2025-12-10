// Damn Vulnerable SCA - Scala/sbt Build File
// DO NOT USE IN PRODUCTION - Contains deliberately vulnerable dependencies

name := "damn-vulnerable-sca-scala"
version := "2.0.0"
scalaVersion := "2.13.12"

organization := "com.scagoat"

// ============================================
// CRITICAL VULNERABILITIES
// ============================================

libraryDependencies ++= Seq(
  // CVE-2021-44228 - Log4Shell
  "org.apache.logging.log4j" % "log4j-core" % "2.14.1",
  "org.apache.logging.log4j" % "log4j-api" % "2.14.1",

  // CVE-2022-1471 - SnakeYAML RCE
  "org.yaml" % "snakeyaml" % "1.30",

  // CVE-2020-9547 - Jackson RCE
  "com.fasterxml.jackson.core" % "jackson-databind" % "2.9.10",
  "com.fasterxml.jackson.module" %% "jackson-module-scala" % "2.9.10",

  // CVE-2022-42889 - Commons Text
  "org.apache.commons" % "commons-text" % "1.9",

  // ============================================
  // HIGH SEVERITY VULNERABILITIES
  // ============================================

  // CVE-2020-26217 - XStream RCE
  "com.thoughtworks.xstream" % "xstream" % "1.4.13",

  // CVE-2015-7501 - Commons Collections
  "commons-collections" % "commons-collections" % "3.2.1",

  // CVE-2021-42392 - H2 Database RCE
  "com.h2database" % "h2" % "1.4.200",

  // ============================================
  // DATABASE
  // ============================================

  "org.postgresql" % "postgresql" % "42.2.18",
  "mysql" % "mysql-connector-java" % "8.0.16",

  // ============================================
  // HTTP/NETWORKING
  // ============================================

  "org.apache.httpcomponents" % "httpclient" % "4.5.12",

  // ============================================
  // CRYPTO
  // ============================================

  // Bouncy Castle with CVE
  "org.bouncycastle" % "bcprov-jdk15on" % "1.66",

  // ============================================
  // TEST DEPENDENCIES
  // ============================================

  "org.scalatest" %% "scalatest" % "3.2.15" % Test
)
