# 🛠️ Comandos Úteis - Flutter

## 📦 Gerenciamento de Dependências

```bash
# Instalar dependências
flutter pub get

# Atualizar dependências
flutter pub upgrade

# Limpar cache de dependências
flutter pub cache repair

# Verificar dependências desatualizadas
flutter pub outdated
```

## 🚀 Executar o App

```bash
# Executar em modo debug
flutter run

# Executar em dispositivo específico
flutter run -d <device_id>

# Executar em modo release
flutter run --release

# Executar em modo profile (para análise de performance)
flutter run --profile

# Hot reload (durante execução)
# Pressione 'r' no terminal

# Hot restart (durante execução)
# Pressione 'R' no terminal
```

## 🔍 Depuração e Análise

```bash
# Listar dispositivos conectados
flutter devices

# Verificar configuração do Flutter
flutter doctor

# Verificar configuração detalhada
flutter doctor -v

# Analisar código (linter)
flutter analyze

# Formatar código
flutter format lib/

# Ver logs do app em execução
flutter logs
```

## 🏗️ Build

```bash
# Build APK (Android)
flutter build apk

# Build APK split por ABI (menor tamanho)
flutter build apk --split-per-abi

# Build App Bundle (para Google Play)
flutter build appbundle

# Build iOS
flutter build ios

# Build para release
flutter build apk --release
flutter build ios --release
```

## 🧹 Limpeza

```bash
# Limpar build anterior
flutter clean

# Limpar e reinstalar dependências
flutter clean && flutter pub get

# Remover arquivos gerados
rm -rf build/
```

## 📱 Emuladores

```bash
# Listar emuladores disponíveis
flutter emulators

# Iniciar emulador
flutter emulators --launch <emulator_id>

# Android
emulator -avd <nome_do_emulator>

# iOS
open -a Simulator
```

## 🧪 Testes

```bash
# Executar todos os testes
flutter test

# Executar teste específico
flutter test test/widget_test.dart

# Executar testes com coverage
flutter test --coverage

# Ver cobertura de testes
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

## 📊 Performance

```bash
# Verificar tamanho do app
flutter build apk --analyze-size

# Profile de performance
flutter run --profile --trace-startup

# DevTools
flutter pub global activate devtools
flutter pub global run devtools
```

## 🔧 Configuração do Projeto

```bash
# Criar novo projeto Flutter
flutter create nome_do_projeto

# Adicionar plataforma
flutter create --platforms=web,macos,linux .

# Verificar configuração do projeto
flutter config
```

## 📝 Úteis para NFC

```bash
# Verificar permissões Android
adb shell dumpsys package com.example.nfc_reader_app | grep permission

# Ver logs de NFC no Android
adb logcat | grep -i nfc

# Limpar dados do app (Android)
adb shell pm clear com.example.nfc_reader_app

# Reinstalar app
flutter clean && flutter pub get && flutter run
```

## 🐛 Debug Específico

```bash
# Debug detalhado
flutter run -v

# Debug de build
flutter build apk -v

# Ver árvore de widgets
# Durante execução, pressione 'w' no terminal

# Ver performance overlay
# Durante execução, pressione 'p' no terminal

# Ver performance de pintura
# Durante execução, pressione 'P' no terminal
```

## 📲 ADB (Android Debug Bridge)

```bash
# Listar dispositivos conectados
adb devices

# Instalar APK
adb install build/app/outputs/flutter-apk/app-release.apk

# Desinstalar app
adb uninstall com.example.nfc_reader_app

# Ver logs
adb logcat

# Limpar logs
adb logcat -c

# Screenshot
adb shell screencap -p /sdcard/screenshot.png
adb pull /sdcard/screenshot.png
```

## 🍎 iOS Específico

```bash
# Abrir no Xcode
open ios/Runner.xcworkspace

# Listar simuladores iOS
xcrun simctl list devices

# Boot simulador
xcrun simctl boot "iPhone 14 Pro"

# Instalar app no simulador
flutter install -d <simulator_id>
```

## 🔄 Atualização do Flutter

```bash
# Atualizar Flutter
flutter upgrade

# Verificar versão
flutter --version

# Mudar de canal
flutter channel stable
flutter channel beta
flutter channel dev
```

## 📦 Pub.dev

```bash
# Procurar por pacotes
flutter pub search nfc

# Ver informações de um pacote
flutter pub show nfc_manager

# Adicionar dependência
flutter pub add nfc_manager

# Remover dependência
flutter pub remove nfc_manager
```

## 🎯 Atalhos Durante Execução

Quando o app está rodando (`flutter run`), você pode usar:

- `r` - Hot reload (recarregar código)
- `R` - Hot restart (reiniciar app)
- `h` - Listar todos os comandos
- `c` - Limpar console
- `q` - Sair
- `w` - Debug widget tree
- `p` - Toggle performance overlay
- `P` - Toggle performance de pintura
- `o` - Toggle platform (Android/iOS)
- `z` - Toggle elevation
- `t` - Toggle baseline painting
- `a` - Toggle widget inspector

## 💡 Dicas

1. **Sempre limpe antes de builds importantes:**
   ```bash
   flutter clean && flutter pub get
   ```

2. **Para problemas de cache:**
   ```bash
   flutter pub cache repair
   ```

3. **Para análise completa:**
   ```bash
   flutter doctor -v && flutter analyze
   ```

4. **Para debug de performance:**
   ```bash
   flutter run --profile --trace-skia
   ```

5. **Para ver tamanho do bundle:**
   ```bash
   flutter build apk --analyze-size
   ```

## 🚨 Solução de Problemas Comuns

### Gradle issues (Android)
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### Pods issues (iOS)
```bash
cd ios
rm -rf Pods Podfile.lock
pod install
cd ..
flutter clean
flutter pub get
```

### Plugin issues
```bash
flutter clean
flutter pub cache repair
flutter pub get
```

---

**Mantenha este arquivo como referência rápida! 📚**



