#!/bin/bash

echo "╔════════════════════════════════════════════════════════════╗"
echo "║     🚀 Запуск приложения Patison Practice на Pixel_6      ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Проверка, запущен ли эмулятор
if adb devices | grep -q "emulator-5554"; then
    echo "✅ Эмулятор Pixel_6 уже запущен"
else
    echo "📱 Запуск эмулятора Pixel_6..."
    ~/Android/Sdk/emulator/emulator -avd Pixel_6 -no-snapshot -show-kernel -verbose > /tmp/emulator_verbose.log 2>&1 &
    EMULATOR_PID=$!
    echo "   PID: $EMULATOR_PID"
    echo "⏳ Ожидание загрузки эмулятора (40 секунд)..."
    sleep 40
    
    # Проверка успешного запуска
    if adb devices | grep -q "emulator-5554"; then
        echo "✅ Эмулятор успешно запущен!"
    else
        echo "❌ Ошибка: эмулятор не запустился"
        exit 1
    fi
fi

echo ""
echo "🔨 Сборка приложения..."
cd /home/ru6ik/Desktop/Alina/DID/patison_practice/android
./gradlew assembleDebug > /tmp/gradle_build.log 2>&1

if [ $? -eq 0 ]; then
    echo "✅ Сборка успешна!"
else
    echo "❌ Ошибка сборки. Смотрите лог: /tmp/gradle_build.log"
    exit 1
fi

echo ""
echo "📦 Установка приложения на эмулятор..."
cd /home/ru6ik/Desktop/Alina/DID/patison_practice
adb -s emulator-5554 install -r build/app/outputs/apk/debug/app-debug.apk

if [ $? -eq 0 ]; then
    echo "✅ Приложение установлено!"
else
    echo "❌ Ошибка установки"
    exit 1
fi

echo ""
echo "🚀 Запуск приложения..."
adb -s emulator-5554 shell am start -n com.example.patison_practice/com.example.patison_practice.MainActivity

echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║              ✅ ПРИЛОЖЕНИЕ УСПЕШНО ЗАПУЩЕНО!              ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo "📱 Проверьте эмулятор Pixel_6 - приложение должно быть открыто"
echo ""
echo "💡 Полезные команды:"
echo "   adb logcat | grep Flutter     # Просмотр логов Flutter"
echo "   adb -s emulator-5554 shell am force-stop com.example.patison_practice  # Остановить приложение"
echo ""

