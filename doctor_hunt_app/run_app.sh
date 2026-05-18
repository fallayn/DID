#!/bin/bash

# Скрипт для запуска Doctor Hunt App на эмуляторе Pixel_6
# Использует Gradle для сборки и ADB для установки

set -e

PROJECT_DIR="/home/ru6ik/Desktop/Alina/DID/doctor_hunt_app"
EMULATOR_NAME="Pixel_6"
EMULATOR_SERIAL="emulator-5554"
PACKAGE_NAME="com.example.doctor_hunt_app"
ACTIVITY_NAME="com.example.doctor_hunt_app.MainActivity"

echo "=== Doctor Hunt App Launcher ==="
echo ""

# Проверяем, запущен ли эмулятор
echo "Проверка статуса эмулятора..."
if adb devices | grep -q "$EMULATOR_SERIAL"; then
    echo "✓ Эмулятор уже запущен"
else
    echo "Запуск эмулятора $EMULATOR_NAME..."
    ~/Android/Sdk/emulator/emulator -avd "$EMULATOR_NAME" -no-snapshot -show-kernel -verbose &

    echo "Ожидание загрузки эмулятора (40 секунд)..."
    sleep 40

    if adb devices | grep -q "$EMULATOR_SERIAL"; then
        echo "✓ Эмулятор успешно запущен"
    else
        echo "✗ Ошибка: эмулятор не запустился"
        exit 1
    fi
fi

echo ""
echo "Переход в директорию проекта..."
cd "$PROJECT_DIR"

echo ""
echo "Сборка APK с помощью Flutter..."
flutter build apk --debug

if [ $? -eq 0 ]; then
    echo "✓ Сборка успешна"
else
    echo "✗ Ошибка сборки"
    exit 1
fi

echo ""
echo "Установка APK на эмулятор..."
APK_PATH="build/app/outputs/flutter-apk/app-debug.apk"

if [ -f "$APK_PATH" ]; then
    adb -s "$EMULATOR_SERIAL" install -r "$APK_PATH"

    if [ $? -eq 0 ]; then
        echo "✓ APK успешно установлен"
    else
        echo "✗ Ошибка установки APK"
        exit 1
    fi
else
    echo "✗ APK файл не найден: $APK_PATH"
    exit 1
fi

echo ""
echo "Запуск приложения..."
adb -s "$EMULATOR_SERIAL" shell am start -n "$PACKAGE_NAME/$ACTIVITY_NAME"

if [ $? -eq 0 ]; then
    echo ""
    echo "✓ Приложение успешно запущено!"
    echo ""
    echo "Для просмотра логов используйте:"
    echo "  adb -s $EMULATOR_SERIAL logcat | grep flutter"
else
    echo "✗ Ошибка запуска приложения"
    exit 1
fi
