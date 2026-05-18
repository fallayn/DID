# 🚀 Запуск приложения на эмуляторе Pixel_6

## ✅ Текущий статус

- ✓ Проект создан и готов
- ✓ Эмулятор Pixel_6 запущен (emulator-5554)
- ✓ Код проверен (flutter analyze - без ошибок)

---

## 📱 СПОСОБ 1: Через Android Studio (САМЫЙ ПРОСТОЙ)

### Шаги:

1. **Откройте Android Studio**

2. **Откройте проект:**
   - File → Open
   - Выберите папку: `/home/ru6ik/Desktop/Alina/DID/patison_practice`
   - Нажмите OK

3. **Дождитесь индексации проекта** (1-2 минуты)

4. **Выберите устройство:**
   - В верхней панели найдите выпадающий список устройств
   - Выберите: `Pixel_6 (emulator-5554)` или `Pixel 6 API XX`

5. **Запустите приложение:**
   - Нажмите зеленую кнопку ▶️ **Run** (или Shift+F10)
   - Или: Run → Run 'main.dart'

6. **Готово!** Приложение установится и запустится на эмуляторе

---

## 📱 СПОСОБ 2: Через скрипт (БЫСТРЫЙ)

Создан готовый скрипт для запуска:

```bash
cd /home/ru6ik/Desktop/Alina/DID/patison_practice
./run_on_pixel6.sh
```

Скрипт автоматически:
- Проверит, запущен ли эмулятор
- Запустит эмулятор, если нужно
- Установит и запустит приложение

---

## 📱 СПОСОБ 3: Через терминал вручную

### Если эмулятор НЕ запущен:

```bash
# 1. Запустить эмулятор
~/Android/Sdk/emulator/emulator -avd Pixel_6 &

# 2. Подождать 30 секунд

# 3. Проверить, что эмулятор запущен
adb devices

# 4. Запустить приложение
cd /home/ru6ik/Desktop/Alina/DID/patison_practice
flutter run -d emulator-5554
```

### Если эмулятор УЖЕ запущен:

```bash
cd /home/ru6ik/Desktop/Alina/DID/patison_practice
flutter run -d emulator-5554
```

---

## 🔧 Решение проблем

### Проблема: "unionfs failed" или "Flutter SDK not found"

**Решение:** Используйте Android Studio (Способ 1) - там Flutter SDK работает корректно

### Проблема: Эмулятор не запускается

**Решение:**
```bash
# Проверить список эмуляторов
emulator -list-avds

# Запустить через полный путь
~/Android/Sdk/emulator/emulator -avd Pixel_6
```

### Проблема: "No devices found"

**Решение:**
```bash
# Проверить подключенные устройства
adb devices

# Перезапустить ADB
adb kill-server
adb start-server
adb devices
```

### Проблема: Приложение не устанавливается

**Решение:**
```bash
cd /home/ru6ik/Desktop/Alina/DID/patison_practice
flutter clean
flutter pub get
flutter run -d emulator-5554
```

---

## 📋 Полезные команды

```bash
# Список всех эмуляторов
emulator -list-avds

# Список подключенных устройств
adb devices

# Остановить эмулятор
adb -s emulator-5554 emu kill

# Проверка Flutter
flutter doctor

# Очистка проекта
flutter clean

# Обновление зависимостей
flutter pub get
```

---

## 🎯 Что должно получиться

После успешного запуска вы увидите:

1. **На эмуляторе:**
   - Верхняя часть: фиолетовый фон с круглым фото Jason Statham
   - Нижняя часть: белая форма с 4 полями ввода
   - Фиолетовая кнопка "Отправить" внизу

2. **В терминале:**
   - Сообщения о сборке приложения
   - "Flutter run key commands"
   - "An Observatory debugger and profiler..."

---

## 📂 Структура проекта

```
patison_practice/
├── lib/
│   └── main.dart              # Основной код
├── android/                   # Android конфигурация
├── ios/                       # iOS конфигурация
├── pubspec.yaml              # Зависимости
├── README.md                 # Документация (EN)
├── ИНСТРУКЦИЯ.md             # Инструкция (RU)
├── ЗАПУСК_НА_PIXEL6.md       # Этот файл
└── run_on_pixel6.sh          # Скрипт запуска
```

---

## ⚡ Горячие клавиши во время работы приложения

После запуска в терминале доступны команды:

- `r` - Hot reload (быстрая перезагрузка)
- `R` - Hot restart (полная перезагрузка)
- `h` - Помощь
- `q` - Выход

---

**Дата создания:** 17 мая 2026  
**Проект:** Patison Practice - Мобильная верстка Flutter  
**Эмулятор:** Pixel_6 (emulator-5554)

