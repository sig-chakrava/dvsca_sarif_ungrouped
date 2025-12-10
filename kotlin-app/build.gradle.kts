// Damn Vulnerable SCA - Kotlin/Gradle Build File
// DO NOT USE IN PRODUCTION - Contains deliberately vulnerable dependencies

plugins {
    kotlin("jvm") version "1.4.32"  // Older Kotlin version
    kotlin("plugin.spring") version "1.4.32"
    id("org.springframework.boot") version "2.4.5"
    id("io.spring.dependency-management") version "1.0.11.RELEASE"

    // Vulnerable plugins
    id("com.github.spotbugs") version "4.5.1"
    id("org.owasp.dependencycheck") version "6.0.3"
}

group = "com.scagoat"
version = "2.0.0"
java.sourceCompatibility = JavaVersion.VERSION_1_8

repositories {
    mavenCentral()
    mavenLocal()
}

dependencies {
    // ============================================
    // CRITICAL VULNERABILITIES
    // ============================================

    // CVE-2021-44228 - Log4Shell
    implementation("org.apache.logging.log4j:log4j-core:2.14.1")
    implementation("org.apache.logging.log4j:log4j-api:2.14.1")

    // CVE-2022-22965 - Spring4Shell
    implementation("org.springframework:spring-webmvc:5.3.17")

    // CVE-2020-9547 - Jackson RCE
    implementation("com.fasterxml.jackson.core:jackson-databind:2.9.10")
    implementation("com.fasterxml.jackson.module:jackson-module-kotlin:2.9.10")

    // CVE-2022-42889 - Commons Text
    implementation("org.apache.commons:commons-text:1.9")

    // CVE-2022-1471 - SnakeYAML
    implementation("org.yaml:snakeyaml:1.30")

    // ============================================
    // HIGH SEVERITY VULNERABILITIES
    // ============================================

    // CVE-2020-26217 - XStream
    implementation("com.thoughtworks.xstream:xstream:1.4.13")

    // CVE-2015-7501 - Commons Collections
    implementation("commons-collections:commons-collections:3.2.1")

    // CVE-2021-42392 - H2 Database
    implementation("com.h2database:h2:1.4.200")

    // CVE-2021-42550 - Logback
    implementation("ch.qos.logback:logback-core:1.2.7")
    implementation("ch.qos.logback:logback-classic:1.2.7")

    // ============================================
    // SPRING BOOT STARTERS
    // ============================================

    implementation("org.springframework.boot:spring-boot-starter-web")
    implementation("org.springframework.boot:spring-boot-starter-data-jpa")
    implementation("org.springframework.boot:spring-boot-starter-security")
    implementation("org.springframework.boot:spring-boot-starter-websocket")

    // ============================================
    // KOTLIN SPECIFIC
    // ============================================

    implementation("org.jetbrains.kotlin:kotlin-reflect")
    implementation("org.jetbrains.kotlin:kotlin-stdlib-jdk8")
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.4.3")
    implementation("org.jetbrains.kotlinx:kotlinx-serialization-json:1.1.0")

    // ============================================
    // KTOR (Kotlin HTTP framework)
    // ============================================

    implementation("io.ktor:ktor-server-core:1.5.4")
    implementation("io.ktor:ktor-server-netty:1.5.4")
    implementation("io.ktor:ktor-client-core:1.5.4")
    implementation("io.ktor:ktor-client-cio:1.5.4")

    // ============================================
    // DATABASE
    // ============================================

    implementation("org.postgresql:postgresql:42.2.18")
    implementation("mysql:mysql-connector-java:8.0.16")

    // Exposed ORM
    implementation("org.jetbrains.exposed:exposed-core:0.29.1")
    implementation("org.jetbrains.exposed:exposed-dao:0.29.1")
    implementation("org.jetbrains.exposed:exposed-jdbc:0.29.1")

    // ============================================
    // HTTP CLIENTS
    // ============================================

    implementation("org.apache.httpcomponents:httpclient:4.5.12")
    implementation("com.squareup.okhttp3:okhttp:3.14.9")
    implementation("com.github.kittinunf.fuel:fuel:2.3.1")

    // ============================================
    // CRYPTO
    // ============================================

    implementation("org.bouncycastle:bcprov-jdk15on:1.66")
    implementation("io.jsonwebtoken:jjwt:0.9.1")

    // ============================================
    // TEST DEPENDENCIES
    // ============================================

    testImplementation("org.springframework.boot:spring-boot-starter-test")
    testImplementation("org.jetbrains.kotlin:kotlin-test-junit5")
    testImplementation("io.mockk:mockk:1.10.6")
}

tasks.withType<org.jetbrains.kotlin.gradle.tasks.KotlinCompile> {
    kotlinOptions {
        freeCompilerArgs = listOf("-Xjsr305=strict")
        jvmTarget = "1.8"
    }
}

tasks.withType<Test> {
    useJUnitPlatform()
}

// Dependency check configuration (ironic)
dependencyCheck {
    failBuildOnCVSS = 0f  // Never fail - dangerous!
    format = org.owasp.dependencycheck.reporting.ReportGenerator.Format.ALL
}
