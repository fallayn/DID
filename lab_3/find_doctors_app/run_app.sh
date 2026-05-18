#!/bin/bash

echo "╔════════════════════════════════════════════════════════════╗"
echo "║     🚀 Запуск приложения Find Doctors на Pixel_6          ║"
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
echo "🔨 Сборка и запуск приложения через Flutter..."
cd /home/ru6ik/Desktop/Alina/DID/lab_3/find_doctors_app
flutter run -d emulator-5554 > /tmp/flutter_run.log 2>&1 &
FLUTTER_PID=$!

echo "   PID: $FLUTTER_PID"
echo "⏳ Ожидание запуска приложения (20 секунд)..."
sleep 20

if ps -p $FLUTTER_PID > /dev/null; then
    echo "✅ Приложение запущено!"
else
    echo "❌ Ошибка запуска. Смотрите лог: /tmp/flutter_run.log"
    exit 1
fi

echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║              ✅ ПРИЛОЖЕНИЕ УСПЕШНО ЗАПУЩЕНО!              ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo "📱 Проверьте эмулятор Pixel_6 - приложение должно быть открыто"
echo ""
echo "💡 Полезные команды:"
echo "   adb logcat | grep Flutter     # Просмотр логов Flutter"
echo "   adb -s emulator-5554 shell am force-stop com.example.find_doctors_app  # Остановить приложение"
echo ""
