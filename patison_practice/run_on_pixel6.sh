#!/bin/bash

echo "🚀 Запуск приложения на Pixel_6"
echo "================================"
echo ""

# Проверка, запущен ли эмулятор
if adb devices | grep -q "emulator-5554"; then
    echo "✅ Эмулятор Pixel_6 уже запущен"
else
    echo "📱 Запуск эмулятора Pixel_6..."
    ~/Android/Sdk/emulator/emulator -avd Pixel_6 > /tmp/emulator.log 2>&1 &
    echo "⏳ Ожидание загрузки эмулятора (30 секунд)..."
    sleep 30
fi

echo ""
echo "📦 Установка и запуск приложения..."
echo ""

cd /home/ru6ik/Desktop/Alina/DID/patison_practice
flutter run -d emulator-5554

