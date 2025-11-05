# 📱 Guia de Uso - NFC Reader App

## 🚀 Como Começar

### Passo 1: Instalar Dependências
```bash
flutter pub get
```

### Passo 2: Verificar Dispositivos Conectados
```bash
flutter devices
```

### Passo 3: Executar o App
```bash
# Android
flutter run

# iOS
flutter run -d ios
```

## 🎯 Usando o App

### 1️⃣ Tela Principal
Ao abrir o app, você verá:
- Um grande botão circular roxo (#6200EE) no centro
- Ícone NFC e texto "Tocar para Escanear"

### 2️⃣ Verificação de NFC
O app automaticamente verifica se o dispositivo tem NFC:
- ✅ **NFC Disponível**: Botão ativo e pronto para uso
- ❌ **NFC Não Disponível**: Mensagem de erro aparece

### 3️⃣ Escaneando uma Tag
1. Toque no botão circular roxo
2. O botão muda para estado de "Escaneando..." com um indicador de carregamento
3. Aproxime uma tag NFC do dispositivo
4. Aguarde alguns segundos

### 4️⃣ Visualizando Resultados
Após detectar a tag, um card aparece mostrando:

**✨ UID da Tag:**
- Identificador único da tag em formato hexadecimal
- Exemplo: `04:A1:B2:C3:D4:E5:F6`

**📝 Registros NDEF:**
- Lista de todos os registros encontrados
- Tipos suportados:
  - 📄 **Texto**: Strings legíveis
  - 🔗 **URI/URL**: Links e endereços web
  - 🔢 **Dados Hex**: Outros tipos de dados

### 5️⃣ Cancelar Escaneamento
- Toque no botão novamente enquanto está escaneando
- Ou aguarde o timeout automático

## ⚙️ Configuração do Dispositivo

### Android
1. Abra **Configurações** > **Conexões**
2. Ative o **NFC**
3. Certifique-se de que "Ler e gravar tags NFC" está ativado

### iOS
1. O NFC é ativado automaticamente quando necessário
2. Funciona apenas em iPhone 7 ou superior com iOS 13+

## 🏷️ Testando com Tags NFC

### Onde Conseguir Tags NFC?
- **Cartões NFC**: Disponíveis em lojas de eletrônicos
- **Adesivos NFC**: Tags adesivas para superfícies
- **Smartphones**: Alguns apps permitem emular tags
- **Cartões de transporte**: Muitos usam tecnologia NFC

### Tipos de Tags Compatíveis
- ✅ NFC Forum Type 1, 2, 3, 4
- ✅ ISO 14443 Type A e B
- ✅ ISO 15693
- ✅ FeliCa

## 🔧 Solução de Problemas

### "NFC Não Disponível"
**Soluções:**
- Verifique se seu dispositivo tem hardware NFC
- Certifique-se de que o NFC está ativado nas configurações
- Reinicie o aplicativo

### "Nenhuma Tag Detectada"
**Soluções:**
- Mantenha a tag próxima ao dispositivo por mais tempo
- Tente posições diferentes (o sensor NFC pode estar em locais diferentes)
- Verifique se a tag NFC está funcionando

### "Erro ao Ler Tag"
**Soluções:**
- A tag pode estar danificada
- Tente limpar a superfície da tag
- Use outra tag NFC para testar

### "Nenhum Registro NDEF"
**Explicação:**
- A tag foi detectada com sucesso
- Mas não contém dados NDEF gravados
- O UID ainda é exibido
- Isso é normal para tags vazias

## 📊 Exemplos de Dados

### Exemplo 1: Tag com Texto
```
UID: 04:1A:2B:3C:4D:5E:6F
Registros NDEF:
  Registro 1: Olá, mundo!
```

### Exemplo 2: Tag com URL
```
UID: 04:7F:8E:9D:AC:BD:CE
Registros NDEF:
  Registro 1: https://www.example.com
```

### Exemplo 3: Tag Vazia
```
UID: 04:11:22:33:44:55:66
Registros NDEF:
  Nenhum registro NDEF encontrado
```

## 💡 Dicas

1. **Posicionamento**: Em Android, o sensor NFC geralmente fica na parte traseira central. Em iPhones, fica próximo ao topo.

2. **Tempo de Contato**: Mantenha o dispositivo próximo à tag por pelo menos 2-3 segundos.

3. **Distância**: A tag deve estar a menos de 4cm do dispositivo.

4. **Interferência**: Evite superfícies metálicas que podem interferir no sinal NFC.

5. **Múltiplas Tags**: Se houver várias tags próximas, afaste as outras.

## 🎨 Personalização

O app usa Material Design com tema escuro:
- **Cor Principal**: #6200EE (Roxo)
- **Cor Secundária**: #03DAC6 (Verde Água)
- **Background**: #121212
- **Cards**: #1E1E1E

## 📱 Compatibilidade

### Android
- ✅ Android 5.0 (API 21) ou superior
- ✅ Hardware NFC necessário

### iOS
- ✅ iOS 13.0 ou superior
- ✅ iPhone 7 ou superior
- ✅ Capability "Near Field Communication Tag Reading" necessária

## 🔐 Permissões

### Android
- `android.permission.NFC` - Para acessar o hardware NFC

### iOS
- `NFCReaderUsageDescription` - Descrição do uso do NFC
- Formatos: NDEF e TAG

## 📞 Suporte

Para problemas ou dúvidas:
1. Verifique este guia primeiro
2. Consulte a documentação do `nfc_manager`
3. Verifique as configurações do dispositivo
4. Teste com diferentes tags NFC

## 🎓 Recursos Adicionais

- [Documentação NFC Manager](https://pub.dev/packages/nfc_manager)
- [NFC Forum](https://nfc-forum.org/)
- [Flutter Documentation](https://flutter.dev/docs)

---

**Divirta-se lendo tags NFC! 🚀**



