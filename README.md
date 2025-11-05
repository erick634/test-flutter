# NFC Reader App

Um aplicativo Flutter para leitura de tags NFC com interface moderna e tema escuro.

## Funcionalidades

✨ **Características principais:**
- 📱 Leitura de tags NFC (NDEF)
- 🎯 Botão de scan circular (200x200px) com cor roxa (#6200EE)
- 🔍 Exibição do UID da tag
- 📝 Leitura e exibição de registros NDEF
- ⏳ Estado de carregamento durante o scan
- ❌ Tratamento de erros robusto
- 🌙 Material Design com tema escuro
- 📦 Gerenciamento de estado com StatefulWidget

## Requisitos

- Flutter SDK (>=3.0.0)
- Dispositivo com suporte a NFC
- Android 5.0+ ou iOS 13.0+

## Instalação

1. Clone o repositório ou copie os arquivos
2. Execute o comando para instalar as dependências:

```bash
flutter pub get
```

3. Para Android, certifique-se de que as permissões NFC estão configuradas no `AndroidManifest.xml`
4. Para iOS, configure o `Info.plist` com as permissões NFC e adicione a capability NFC ao seu projeto no Xcode

## Executar o App

```bash
flutter run
```

## Configuração Adicional

### Android

As permissões NFC já estão configuradas no arquivo `android/app/src/main/AndroidManifest.xml`.

### iOS

1. Abra o projeto no Xcode
2. Selecione o target "Runner"
3. Vá em "Signing & Capabilities"
4. Clique em "+ Capability"
5. Adicione "Near Field Communication Tag Reading"

As configurações do `Info.plist` já estão prontas.

## Como Usar

1. Abra o aplicativo
2. Toque no botão circular roxo com o ícone NFC
3. Aproxime uma tag NFC do dispositivo
4. Os dados da tag (UID e registros NDEF) serão exibidos em um card abaixo do botão

## Tratamento de Erros

O app lida com os seguintes cenários:
- ✅ NFC não disponível no dispositivo
- ✅ Nenhuma tag encontrada
- ✅ Erro ao ler a tag
- ✅ Tag sem registros NDEF
- ✅ Erro na sessão NFC

## Estrutura do Projeto

```
lib/
  └── main.dart          # Código principal do app
android/
  └── app/src/main/
      └── AndroidManifest.xml  # Configurações Android
ios/
  └── Runner/
      └── Info.plist     # Configurações iOS
pubspec.yaml             # Dependências do projeto
```

## Dependências

- `nfc_manager: ^3.5.0` - Gerenciamento de NFC

## Observações

- Em dispositivos iOS, o NFC só funciona a partir do iPhone 7 ou superior
- Algumas tags NFC podem não ter registros NDEF
- O app exibe o UID da tag mesmo quando não há registros NDEF disponíveis

## Licença

Este projeto é fornecido como está, sem garantias.



