#!/bin/bash

# Helper script for E-Commerce Analytics TP

function show_help {
    echo "Usage: ./helper.sh [command]"
    echo "Commands:"
    echo "  setup      - Start Docker infrastructure"
    echo "  stop       - Stop Docker infrastructure"
    echo "  build      - Clean and package Maven project"
    echo "  generate   - Run Data Generator"
    echo "  logs       - Show Tomcat logs"
    echo "  clean      - Remove Docker volumes and target dirs"
}

if [ "$1" == "setup" ]; then
    echo "Starting Docker Compose..."
    docker-compose up -d
elif [ "$1" == "stop" ]; then
    echo "Stopping Docker Compose..."
    docker-compose down
elif [ "$1" == "build" ]; then
    echo "Building Project..."
    mvn clean package -DskipTests
elif [ "$1" == "generate" ]; then
    echo "Running Data Generator..."
    mvn -pl data-generator exec:java -Dexec.mainClass="com.ecommerce.generator.DataGenerator"
elif [ "$1" == "logs" ]; then
    docker logs -f ecommerce-tomcat
elif [ "$1" == "clean" ]; then
    docker-compose down -v
    mvn clean
else
    show_help
fi
