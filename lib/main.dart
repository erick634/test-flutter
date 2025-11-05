import 'package:flutter/material.dart';
import 'package:nfc_manager/nfc_manager.dart';
import 'package:nfc_manager/nfc_manager_android.dart';
import 'package:nfc_manager/ndef_record.dart';

void main() {
  runApp(const NFCReaderApp());
}

class NFCReaderApp extends StatelessWidget {
  const NFCReaderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NFC Reader',
      theme: ThemeData.dark().copyWith(
        primaryColor: const Color(0xFF6200EE),
        scaffoldBackgroundColor: const Color(0xFF121212),
        // ✅ Corrigido: CardThemeData agora é o tipo esperado
        cardTheme: const CardThemeData(
          color: Color(0xFF1E1E1E),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
        ),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF6200EE),
          secondary: Color(0xFF03DAC6),
          surface: Color(0xFF1E1E1E),
        ),
      ),
      home: const NFCReaderScreen(),
    );
  }
}

class NFCReaderScreen extends StatefulWidget {
  const NFCReaderScreen({super.key});

  @override
  State<NFCReaderScreen> createState() => _NFCReaderScreenState();
}

class _NFCReaderScreenState extends State<NFCReaderScreen> {
  bool _isScanning = false;
  bool _nfcAvailable = false;
  String? _tagUID;
  List<String> _ndefRecords = [];
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _checkNFCAvailability();
  }

  Future<void> _checkNFCAvailability() async {
    try {
      bool isAvailable = await NfcManager.instance.isAvailable();
      setState(() {
        _nfcAvailable = isAvailable;
        if (!isAvailable) {
          _errorMessage = 'NFC não está disponível neste dispositivo';
        }
      });
    } catch (e) {
      setState(() {
        _nfcAvailable = false;
        _errorMessage = 'Erro ao verificar disponibilidade do NFC: $e';
      });
    }
  }

  Future<void> _startNFCScan() async {
    if (!_nfcAvailable) {
      _showErrorDialog('NFC não está disponível');
      return;
    }

    setState(() {
      _isScanning = true;
      _errorMessage = null;
      _tagUID = null;
      _ndefRecords = [];
    });

    try {
      await NfcManager.instance.startSession(
        pollingOptions: {NfcPollingOption.iso14443, NfcPollingOption.iso15693, NfcPollingOption.iso18092},
        onDiscovered: (NfcTag tag) async {
          try {
            // Obter UID da tag
            String? uid = _extractUID(tag);

            // Ler registros NDEF
            List<String> records = [];

            final ndefTag = NdefAndroid.from(tag);
            if (ndefTag != null) {
              final ndefMessage = ndefTag.cachedNdefMessage;
              if (ndefMessage != null) {
                for (var record in ndefMessage.records) {
                  try {
                    String payload = _decodeNdefRecord(record);
                    records.add(payload);
                  } catch (e) {
                    records.add('Registro binário: ${record.payload.length} bytes');
                  }
                }
              }
            }

            setState(() {
              _tagUID = uid;
              _ndefRecords = records;
              _isScanning = false;
            });

            await NfcManager.instance.stopSession();

            if (records.isEmpty) {
              _showInfoDialog('Tag lida com sucesso, mas não contém registros NDEF');
            }
          } catch (e) {
            setState(() {
              _errorMessage = 'Erro ao processar tag: $e';
              _isScanning = false;
            });
            await NfcManager.instance.stopSession();
          }
        },
      );
    } catch (e) {
      setState(() {
        _errorMessage = 'Erro ao iniciar escaneamento: $e';
        _isScanning = false;
      });
    }
  }

  // ✅ Corrigido: atualizada para usar API v4.x
  String? _extractUID(NfcTag tag) {
    // Tentar obter UID do Android tag
    final androidTag = NfcTagAndroid.from(tag);
    if (androidTag != null) {
      return androidTag.id.map((e) => e.toRadixString(16).padLeft(2, '0')).join(':').toUpperCase();
    }
    
    return 'UID não disponível';
  }

  String _decodeNdefRecord(NdefRecord record) {
    final typeNameFormat = record.typeNameFormat;
    final payload = record.payload;

    if (typeNameFormat == TypeNameFormat.wellKnown) {
      final type = String.fromCharCodes(record.type);

      if (type == 'T') {
        final languageCodeLength = payload[0] & 0x3f;
        final textBytes = payload.sublist(1 + languageCodeLength);
        return String.fromCharCodes(textBytes);
      } else if (type == 'U') {
        final prefixes = [
          '',
          'http://www.',
          'https://www.',
          'http://',
          'https://',
          'tel:',
          'mailto:',
          'ftp://anonymous:anonymous@',
          'ftp://ftp.',
          'ftps://',
          'sftp://',
          'smb://',
          'nfs://',
          'ftp://',
          'dav://',
          'news:',
          'telnet://',
          'imap:',
          'rtsp://',
          'urn:',
          'pop:',
          'sip:',
          'sips:',
          'tftp:',
          'btspp://',
          'btl2cap://',
          'btgoep://',
          'tcpobex://',
          'irdaobex://',
          'file://',
          'urn:epc:id:',
          'urn:epc:tag:',
          'urn:epc:pat:',
          'urn:epc:raw:',
          'urn:epc:',
          'urn:nfc:',
        ];

        final prefixIndex = payload[0];
        if (prefixIndex >= 0 && prefixIndex < prefixes.length) {
          final prefix = prefixes[prefixIndex];
          final uriBytes = payload.sublist(1);
          return prefix + String.fromCharCodes(uriBytes);
        }
      }
    }

    return 'Dados hex: ${payload.map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ')}';
  }

  void _stopScanning() async {
    await NfcManager.instance.stopSession();
    setState(() {
      _isScanning = false;
    });
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Erro'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showInfoDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Informação'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    NfcManager.instance.stopSession();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leitor NFC'),
        centerTitle: true,
        backgroundColor: const Color(0xFF6200EE),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              GestureDetector(
                onTap: _nfcAvailable && !_isScanning
                    ? _startNFCScan
                    : (_isScanning ? _stopScanning : null),
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: const Color(0xFF6200EE),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF6200EE).withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: _isScanning
                      ? const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Escaneando...',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        )
                      : const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.nfc,
                                size: 80,
                                color: Colors.white,
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Tocar para\nEscanear',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 40),
              if (!_nfcAvailable)
                _errorCard(_errorMessage ?? 'NFC Não Disponível', Colors.red),
              if (_tagUID != null)
                Expanded(child: _tagInfoCard()),
              if (_errorMessage != null && _nfcAvailable && _tagUID == null)
                _errorCard(_errorMessage!, Colors.orange),
            ],
          ),
        ),
      ),
    );
  }

  Widget _errorCard(String message, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: color),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tagInfoCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.check_circle, color: Color(0xFF03DAC6)),
                  SizedBox(width: 8),
                  Text(
                    'Tag Detectada',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF03DAC6),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text('UID da Tag:', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _tagUID!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text('Registros NDEF:', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 8),
              if (_ndefRecords.isEmpty)
                const Text('Nenhum registro NDEF encontrado',
                    style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic))
              else
                ..._ndefRecords.asMap().entries.map((entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Text('Registro ${entry.key + 1}: ${entry.value}'),
                    )),
            ],
          ),
        ),
      ),
    );
  }
}
