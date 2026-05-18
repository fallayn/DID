#!/bin/bash

# Скрипт для запуска Flutter приложения в эмуляторе

echo "🚀 Запуск эмулятора Pixel_6..."

# Запускаем эмулятор в фоне
~/Android/Sdk/emulator/emulator -avd Pixel_6 -no-snapshot -show-kernel -verbose > /tmp/emulator_verbose.log 2>&1 &
EMULATOR_PID=$!

echo "📱 Эмулятор запущен (PID: $EMULATOR_PID)"
echo "⏳ Ожидание загрузки эмулятора..."

# Ждем, пока эмулятор полностью загрузится
adb wait-for-device
sleep 10

# Проверяем, что эмулятор готов
while [ "$(adb shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" != "1" ]; do
  echo "   Эмулятор еще загружается..."
  sleep 2
done

echo "✅ Эмулятор готов!"
echo ""

# Получаем ID устройства
DEVICE_ID=$(adb devices | grep emulator | awk '{print $1}')
echo "📱 Устройство: $DEVICE_ID"
echo ""

# Запускаем Flutter приложение
echo "🔨 Запуск Flutter приложения..."
cd "$(dirname "$0")"
flutter run -d "$DEVICE_ID" > /tmp/flutter_run.log 2>&1 &
FLUTTER_PID=$!

echo "✅ Flutter запущен (PID: $FLUTTER_PID)"
echo ""
echo "📋 Логи:"
echo "   Эмулятор: /tmp/emulator_verbose.log"
echo "   Flutter:  /tmp/flutter_run.log"
echo ""
echo "📊 Просмотр логов Flutter в реальном времени:"
echo "   tail -f /tmp/flutter_run.log"
echo ""
echo "🛑 Остановка:"
echo "   kill $FLUTTER_PID  # Остановить Flutter"
echo "   kill $EMULATOR_PID # Остановить эмулятор"
echo ""

# Показываем логи Flutter в реальном времени
tail -f /tmp/flutter_run.log
