#!/usr/bin/env bash
set -euo pipefail

if [ -f "pom.xml" ]; then
    ### Maven 版
    echo "[verify] maven project detected"
    if [ -f "mvnw" ]; then
        MVNW="./mvnw"
    else
        MVNW="mvn"
    fi
    echo "[verify] unit/integration tests"
    $MVNW test

    echo "[verify] package verification"
    $MVNW verify

else
    ### Gradle 版s
    if [ -f "gradlew" ]; then
        GRADLEW="./gradlew"
    else
        GRADLEW="gradle"
    fi

    echo "[verify] tests"
    $GRADLEW test

    echo "[verify] build"
    $GRADLEW build
fi

