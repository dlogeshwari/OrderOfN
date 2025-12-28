@echo off
echo Building Smart Retail Price Engine...
call mvn clean package -DskipTests
if %errorlevel% neq 0 exit /b %errorlevel%

echo Starting Application...
java -jar target/smart-retail-price-engine-0.0.1-SNAPSHOT.jar
