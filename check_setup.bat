@echo off
echo ========================================
echo SmartBudget Setup Verification
echo ========================================
echo.

echo [1/4] Checking Flutter installation...
flutter --version
if %errorlevel% neq 0 (
    echo ERROR: Flutter is not installed or not in PATH
    exit /b 1
)
echo OK: Flutter is installed
echo.

echo [2/4] Checking if we're in the project directory...
if not exist "pubspec.yaml" (
    echo ERROR: pubspec.yaml not found. Make sure you're in the project root.
    exit /b 1
)
echo OK: Found pubspec.yaml
echo.

echo [3/4] Checking if dependencies are installed...
if not exist ".dart_tool\package_config.json" (
    echo WARNING: Dependencies might not be installed. Running flutter pub get...
    flutter pub get
) else (
    echo OK: Dependencies appear to be installed
    echo Running flutter pub get to verify...
    flutter pub get
)
echo.

echo [4/4] Checking for generated Hive adapter...
if exist "lib\models\expense.g.dart" (
    echo OK: Hive adapter is generated (expense.g.dart exists)
) else (
    echo WARNING: Hive adapter not found!
    echo You need to run: flutter pub run build_runner build --delete-conflicting-outputs
    echo Or run: generate.bat
)
echo.

echo ========================================
echo Verification Complete!
echo ========================================
pause

