import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

// Shared preferences import (supports both web and mobile)
import 'package:shared_preferences/shared_preferences.dart';

// MQTT imports only for non-web platforms
import 'package:mqtt_client/mqtt_client.dart'
    if (dart.library.io) 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart'
    if (dart.library.io) 'package:mqtt_client/mqtt_server_client.dart';

import 'l10n/app_localizations.dart';
import 'l10n/language_manager.dart';
import 'widgets/battery_indicator.dart';

class LanguageSelectionApp extends StatefulWidget {
  const LanguageSelectionApp({super.key});

  @override
  State<LanguageSelectionApp> createState() => _LanguageSelectionAppState();
}

class _LanguageSelectionAppState extends State<LanguageSelectionApp> {
  bool _languageSelected = false;

  @override
  void initState() {
    super.initState();
    _checkLanguageSelection();
  }

  Future<void> _checkLanguageSelection() async {
    final prefs = await SharedPreferences.getInstance();
    final hasSelectedLanguage = prefs.getBool('language_selected') ?? false;
    if (hasSelectedLanguage) {
      setState(() {
        _languageSelected = true;
      });
    }
  }

  Future<void> _selectLanguage(String languageCode) async {
    final languageManager = Provider.of<LanguageManager>(context, listen: false);
    await languageManager.setLanguage(languageCode);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('language_selected', true);

    setState(() {
      _languageSelected = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_languageSelected) {
      return const MyApp();
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF3B82F6),
          secondary: Color(0xFF10B981),
          surface: Color(0xFF1F2937),
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: Colors.white,
        ),
      ),
      home: Scaffold(
        backgroundColor: const Color(0xFF111827),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // App Logo/Icon
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF3B82F6).withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.red, Colors.yellow, Colors.green, Colors.blue, Colors.purple],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.directions_run,
                      color: Colors.white,
                      size: 64,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // Title
                Text(
                  AppLocalizations.of(context)?.fitnessTrackerTitle ?? 'FJBV Fitness Tracker',
                  style: GoogleFonts.inter(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 16),

                Text(
                  AppLocalizations.of(context)?.chooseLanguageToGetStarted ?? 'Choose your language to get started',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    color: Colors.white.withOpacity(0.7),
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 60),

                // Language Selection Buttons
                Column(
                  children: [
                    // English Button
                    SizedBox(
                      width: double.infinity,
                      child: _buildLanguageSelectionButton(
                        'English',
                        '🇺🇸',
                        () => _selectLanguage('en'),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Spanish Button
                    SizedBox(
                      width: double.infinity,
                      child: _buildLanguageSelectionButton(
                        'Español',
                        '🇪🇸',
                        () => _selectLanguage('es'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                Text(
                  AppLocalizations.of(context)?.realTimeFitnessMonitoring ?? 'Real-time fitness performance monitoring',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.5),
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageSelectionButton(String language, String flag, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1F2937),
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          side: BorderSide(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              flag,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(width: 16),
            Text(
              language,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final languageManager = Provider.of<LanguageManager>(context);

    return MaterialApp(
      title: 'FJBV Sports Tracker',
      locale: languageManager.currentLocale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('es'),
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF3B82F6),
          secondary: Color(0xFF10B981),
          surface: Color(0xFF1F2937),
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: Colors.white,
        ),
        cardTheme: CardThemeData(
          elevation: 8,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          shadowColor: Colors.black.withOpacity(0.2),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            shadowColor: Colors.black.withOpacity(0.3),
          ),
        ),
        textTheme: GoogleFonts.interTextTheme().apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
      ),
      home: const MqttAppHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MqttAppHome extends StatefulWidget {
  const MqttAppHome({super.key});

  @override
  MqttAppHomeState createState() => MqttAppHomeState();
}

class MqttAppHomeState extends State<MqttAppHome> {
  late MqttServerClient client;

  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _thresholdValueController = TextEditingController();
  String? _selectedThresholdMode;
  String? _selectedThresholdType;

  String _connectionStatus = 'Disconnected';
  String _esp32Status = 'Unknown';
  String _batteryStatus = 'Unknown';

  final List<Map<String, dynamic>> _receivedMessages = [];
  Map<String, dynamic>? _latestParameters;

  Map<String, dynamic>? _currentThresholds;

  List<String> get _sportModes => [
    AppLocalizations.of(context)?.soccerMode ?? 'Soccer',
    AppLocalizations.of(context)?.pedalTennisMode ?? 'Pedal Tennis',
    AppLocalizations.of(context)?.walkingMode ?? 'Walking',
    AppLocalizations.of(context)?.runningMode ?? 'Running',
    AppLocalizations.of(context)?.basketballMode ?? 'Basketball',
  ];

  final List<String> _thresholdTypes = [
    'step',
    'sprint',
    'jump',
    'impact',
    'cod',
    'turn',
  ];

  int? _selectedModeIndex;

  int _currentIndex = 0;

  // For graph filtering:
  String _selectedFilter = 'Day'; // 'Year', 'Month', 'Day'
  DateTime _selectedDate = DateTime.now();

  // Helper methods for sport icons and colors
  IconData _getSportIcon(String sport) {
    switch (sport.toLowerCase()) {
      case 'soccer':
        return Icons.sports_soccer;
      case 'pedal tennis':
        return Icons.sports_tennis;
      case 'walking':
        return Icons.directions_walk;
      case 'running':
        return Icons.directions_run;
      case 'basketball':
        return Icons.sports_basketball;
      default:
        return Icons.sports;
    }
  }

  Color _getSportColor(String sport) {
    switch (sport.toLowerCase()) {
      case 'soccer':
        return const Color(0xFF2563EB);
      case 'pedal tennis':
        return const Color(0xFF059669);
      case 'walking':
        return const Color(0xFFD97706);
      case 'running':
        return const Color(0xFFDC2626);
      case 'basketball':
        return const Color(0xFF7C3AED);
      default:
        return const Color(0xFF3B82F6);
    }
  }



  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      _initializeClient();
    } else {
      // Web demo mode - simulate connection after delay
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() => _connectionStatus = 'Demo Mode (Web)');
          _loadDemoData();
        }
      });
    }
  }

  void _initializeClient() {
    if (kIsWeb) return; // Skip MQTT initialization on web

    client = MqttServerClient(
      'c9f153bc4cda446ca102cb868f54db47.s1.eu.hivemq.cloud',
      'flutter_${DateTime.now().millisecondsSinceEpoch}',
    );

    client.port = 8883;
    client.secure = true;
    client.logging(on: true);

    client.onBadCertificate = (dynamic cert) => true;

    client.onConnected = () {
      setState(() => _connectionStatus = 'Connected');
      debugPrint('[STATUS] Connected to HiveMQ Cloud!');

      client.subscribe('sports_tracker/data', MqttQos.atLeastOnce);
      client.subscribe('sports_tracker/mode_cmd', MqttQos.atLeastOnce);
      client.subscribe('sports_tracker/thresholds/get', MqttQos.atLeastOnce);
      client.subscribe('sports_tracker/status', MqttQos.atLeastOnce);
      client.subscribe('sports_tracker/battery', MqttQos.atLeastOnce);
    };

    client.onDisconnected = () {
      setState(() {
        _connectionStatus = 'Disconnected';
        _esp32Status = 'Unknown';
        _batteryStatus = 'Unknown';
      });
      debugPrint('[STATUS] Disconnected from broker.');
    };

    client.onSubscribed = (String topic) {
      debugPrint('[STATUS] Subscribed to topic: $topic');
    };
  }

  void _loadDemoData() {
    // Load sample data for web demo
    final demoData = [
      {
        'timestamp': DateTime.now().subtract(const Duration(minutes: 10)).toIso8601String(),
        'steps': 1250,
        'distance': 850.5,
        'maxSpeed': 8.5,
        'jumps': 45,
        'avgJumpHeight': 0.35,
        'sprints': 8,
        'sprintDistance': 120.0,
        'ballHits': 23,
        'avgBallHitForce': 15.2,
        'codCount': 12,
        'turns': 28,
        'mode': 'running'
      },
      {
        'timestamp': DateTime.now().subtract(const Duration(minutes: 5)).toIso8601String(),
        'steps': 1450,
        'distance': 1020.3,
        'maxSpeed': 9.2,
        'jumps': 52,
        'avgJumpHeight': 0.42,
        'sprints': 10,
        'sprintDistance': 150.0,
        'ballHits': 28,
        'avgBallHitForce': 16.8,
        'codCount': 15,
        'turns': 32,
        'mode': 'running'
      },
      {
        'timestamp': DateTime.now().toIso8601String(),
        'steps': 1650,
        'distance': 1200.8,
        'maxSpeed': 10.1,
        'jumps': 58,
        'avgJumpHeight': 0.38,
        'sprints': 12,
        'sprintDistance': 180.0,
        'ballHits': 32,
        'avgBallHitForce': 17.5,
        'codCount': 18,
        'turns': 35,
        'mode': 'running'
      }
    ];

    setState(() {
      _receivedMessages.addAll(demoData);
      _latestParameters = demoData.last;
      _esp32Status = 'Demo';
      _batteryStatus = '85%';
    });
  }

  Future<void> _connectToMqtt() async {
    if (kIsWeb) {
      // Web demo mode - simulate connection
      setState(() => _connectionStatus = 'Connecting...');
      await Future.delayed(const Duration(seconds: 1));
      setState(() => _connectionStatus = 'Demo Mode (Web)');
      return;
    }

    try {
      setState(() => _connectionStatus = 'Connecting...');

      await client.connect('saleemshahzad', 'Saleem786+');

      if (client.connectionStatus?.state == MqttConnectionState.connected) {
        client.updates?.listen((List<MqttReceivedMessage<MqttMessage>> messages) {
          final recMessage = messages[0];
          final topic = recMessage.topic;
          final mqttMessage = recMessage.payload as MqttPublishMessage;
          final payload = MqttPublishPayload.bytesToStringAsString(
            mqttMessage.payload.message,
          );
          debugPrint('[DATA] Received on $topic: $payload');

          try {
            if (topic == 'sports_tracker/status') {
              setState(() {
                _esp32Status = payload;
              });
              // Show status update notification
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Tracker Status: ${payload.toUpperCase()}',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                    backgroundColor: payload.toLowerCase() == 'connected' ? Colors.green : Colors.orange,
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
              return;
            }

            if (topic == 'sports_tracker/battery') {
              setState(() {
                _batteryStatus = payload;
              });
              return;
            }

            if (topic == 'sports_tracker/thresholds/get') {
              final Map<String, dynamic> thresholdJson = jsonDecode(payload);
              setState(() {
                _currentThresholds = thresholdJson;
              });
              return;
            }

            if (topic == 'sports_tracker/data') {
              final Map<String, dynamic> jsonData = jsonDecode(payload);

              // Ensure timestamp present:
              if (!jsonData.containsKey('timestamp')) {
                jsonData['timestamp'] = DateTime.now().toIso8601String();
              }

              setState(() {
                _receivedMessages.insert(0, jsonData);
                _latestParameters = jsonData;
                if (_receivedMessages.length > 100) {
                  _receivedMessages.removeLast();
                }
              });

              // Show data received notification (only for first few messages to avoid spam)
              if (_receivedMessages.length <= 3 && mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      '📊 Live data received from ESP32!',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                    backgroundColor: Colors.blue,
                    duration: Duration(seconds: 1),
                  ),
                );
              }
              return;
            }
          } catch (e) {
            debugPrint('[ERROR] JSON parsing failed: $e');
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '⚠️ Data parsing error: ${e.toString()}',
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.red,
                  duration: const Duration(seconds: 3),
                ),
              );
            }
          }
        });
      } else {
        setState(() => _connectionStatus = 'Connection Failed');
        debugPrint('[ERROR] MQTT connection failed - status: ${client.connectionStatus}');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                '❌ Failed to connect to MQTT broker. Check your internet connection.',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
              backgroundColor: Colors.red,
              duration: Duration(seconds: 4),
            ),
          );
        }
      }
    } catch (e) {
      setState(() => _connectionStatus = 'Connection Failed');
      debugPrint('[ERROR] Connection exception: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '❌ Connection error: ${e.toString()}',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            ),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    }
  }

  Future<void> _publishMode(String mode, [int? modeIndex]) async {
    if (kIsWeb) {
      // Web demo mode - simulate mode change
      setState(() {
        _selectedModeIndex = modeIndex;
      });
      if (mounted && modeIndex != null) {
        final sportName = _sportModes[modeIndex];
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '✅ $sportName mode activated! (Demo)',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            ),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );
      }
      return;
    }

    if (client.connectionStatus?.state == MqttConnectionState.connected) {
      final builder = MqttClientPayloadBuilder();
      builder.addString(mode);

      client.publishMessage(
        'sports_tracker/mode_cmd',
        MqttQos.atLeastOnce,
        builder.payload!,
      );

      debugPrint('[STATUS] Published mode: $mode to sports_tracker/mode_cmd');

      if (modeIndex != null) {
        setState(() {
          _selectedModeIndex = modeIndex;
        });

        // Show success feedback
        if (mounted) {
          final sportName = _sportModes[modeIndex];
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '✅ $sportName mode activated!',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 2),
            ),
          );
        }
      } else {
        setState(() {
          _selectedModeIndex = null;
        });
      }
    } else {
      debugPrint('[ERROR] Not connected to broker');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              '❌ Cannot change mode: Not connected to MQTT broker',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            ),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 3),
          ),
        );
      }
    }
  }

  Future<void> _publishThreshold() async {
    if (_selectedThresholdMode == null ||
        _selectedThresholdType == null ||
        _thresholdValueController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)?.pleaseSelectModeTypeValue ?? 'Please select mode, type and enter a value')),
      );
      return;
    }

    if (kIsWeb) {
      // Web demo mode - simulate threshold update
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Threshold update sent! (Demo Mode)')),
        );
      }
      setState(() {
        _selectedThresholdMode = null;
        _selectedThresholdType = null;
      });
      _thresholdValueController.clear();
      return;
    }

    if (client.connectionStatus?.state == MqttConnectionState.connected) {
      final message =
          'mode=${_selectedThresholdMode!},type=${_selectedThresholdType!},value=${_thresholdValueController.text}';
      final builder = MqttClientPayloadBuilder();
      builder.addString(message);

      client.publishMessage(
        'sports_tracker/thresholds/set',
        MqttQos.atLeastOnce,
        builder.payload!,
      );

      debugPrint('[STATUS] Published threshold set message: $message');

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Threshold update sent')),
      );

      setState(() {
        _selectedThresholdMode = null;
        _selectedThresholdType = null;
      });
      _thresholdValueController.clear();
    } else {
      debugPrint('[ERROR] Not connected to broker');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Not connected to MQTT broker')),
        );
      }
    }
  }

  Future<void> _sendPing() async {
    if (kIsWeb) {
      // Web demo mode - simulate ping
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Trying to connect to tracker...',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            ),
            backgroundColor: Colors.blue,
            duration: Duration(seconds: 2),
          ),
        );
      }
      return;
    }

    if (client.connectionStatus?.state == MqttConnectionState.connected) {
      // Show connection attempt message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Trying to connect to tracker...',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            ),
            backgroundColor: Colors.blue,
            duration: Duration(seconds: 2),
          ),
        );
      }

      final builder = MqttClientPayloadBuilder();
      builder.addString('ping');

      client.publishMessage(
        'sports_tracker/ping',
        MqttQos.atLeastOnce,
        builder.payload!,
      );

      debugPrint('[STATUS] Sent ping to ESP32');
    } else {
      debugPrint('[ERROR] Cannot ping, not connected');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Not connected to MQTT broker')),
        );
      }
    }
  }

  Widget _buildStatIcon(String label, dynamic value, IconData icon, {String? unit}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 28, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 4),
            Text(
              value.toString() + (unit ?? ''),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(fontSize: 10, color: Theme.of(context).colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  List<List<Map<String, Object>>> _paginateStats(List<Map<String, Object>> stats, int pageSize) {
    List<List<Map<String, Object>>> pages = [];
    for (var i = 0; i < stats.length; i += pageSize) {
      pages.add(
        stats.sublist(
          i,
          i + pageSize > stats.length ? stats.length : i + pageSize,
        ),
      );
    }
    return pages;
  }

  /// --- Pages ---

  // Helper function to determine connection status color based on MQTT and ESP32 status
  Map<String, Color> _getConnectionStatusColors() {
    final mqttConnected = _connectionStatus == 'Connected' || _connectionStatus == 'Demo Mode (Web)';
    final esp32Connected = _esp32Status.toLowerCase() == 'connected' || _esp32Status.toLowerCase() == 'demo';

    if (mqttConnected && esp32Connected) {
      // Both connected - Red
      return {
        'background': const Color(0xFFEF4444).withOpacity(0.1),
        'border': const Color(0xFFEF4444).withOpacity(0.3),
        'icon': const Color(0xFFEF4444),
      };
    } else if (mqttConnected && !esp32Connected) {
      // Only MQTT connected - Yellow
      return {
        'background': const Color(0xFFF59E0B).withOpacity(0.1),
        'border': const Color(0xFFF59E0B).withOpacity(0.3),
        'icon': const Color(0xFFF59E0B),
      };
    } else if (!mqttConnected && esp32Connected) {
      // Only ESP32 connected - Green
      return {
        'background': const Color(0xFF10B981).withOpacity(0.1),
        'border': const Color(0xFF10B981).withOpacity(0.3),
        'icon': const Color(0xFF10B981),
      };
    } else {
      // Neither connected - Grey/Red for disconnected
      return {
        'background': const Color(0xFFEF4444).withOpacity(0.1),
        'border': const Color(0xFFEF4444).withOpacity(0.3),
        'icon': const Color(0xFFEF4444),
      };
    }
  }

  Widget _buildConnectionModePage() {
    final isConnected = _connectionStatus == 'Connected' || _connectionStatus == 'Demo Mode (Web)';
    final isConnecting = _connectionStatus == 'Connecting...';
    final statusColors = _getConnectionStatusColors();

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF111827),
            Color(0xFF1F2937),
            Color(0xFF374151),
          ],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: [
              // Content based on connection status
              if (!isConnected) ...[
                // Welcome Section - When Disconnected (Full screen)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1F2937),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF3B82F6).withOpacity(0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.fitness_center,
                          color: Colors.white,
                          size: 48,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        AppLocalizations.of(context)?.welcomeToFJBV ?? 'Welcome to FJBV Fitness Tracker',
                        style: GoogleFonts.inter(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        AppLocalizations.of(context)?.realTimeFitnessMonitoring ?? 'Real-time fitness performance monitoring',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.7),
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF3B82F6).withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton.icon(
                          onPressed: isConnecting ? null : _connectToMqtt,
                          icon: Icon(
                            isConnecting ? Icons.hourglass_empty : Icons.wifi,
                            size: 20,
                          ),
                          label: Text(
                            isConnecting
                                ? (AppLocalizations.of(context)?.connecting ?? 'Connecting...')
                                : (AppLocalizations.of(context)?.connectToTracker ?? 'Connect to Tracker'),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            foregroundColor: Colors.white,
                            shadowColor: Colors.transparent,
                            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                // Header Section - When Connected
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 24),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF3B82F6).withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.red, Colors.yellow, Colors.green, Colors.blue, Colors.purple],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.directions_run,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.of(context)?.fitnessTrackerTitle ?? 'FJBV Fitness Tracker',
                              style: GoogleFonts.inter(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: -0.5,
                              ),
                              maxLines: 2,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppLocalizations.of(context)?.realTimeFitnessMonitoringShort ?? 'Real time fitness monitoring',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: Colors.white.withOpacity(0.8),
                                fontWeight: FontWeight.w400,
                              ),
                              maxLines: 2,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Activity Selection Section - When Connected
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1F2937),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF3B82F6).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.sports,
                              color: Color(0xFF3B82F6),
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            AppLocalizations.of(context)?.chooseActivityMode ?? 'Choose Activity Mode',
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppLocalizations.of(context)?.selectSportToTrack ?? 'Select the sport you want to track',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.7),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Sport Mode Grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.0,
                        ),
                        itemCount: _sportModes.length,
                        itemBuilder: (context, index) {
                          return _buildSportModeCard(
                            _sportModes[index],
                            _getSportIcon(_sportModes[index]),
                            _getSportColor(_sportModes[index]),
                            index,
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Quick Actions - When Connected
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1F2937),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)?.quickActions ?? 'Quick Actions',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildQuickActionButton(
                              AppLocalizations.of(context)?.refresh ?? 'Refresh',
                              Icons.refresh,
                              const Color(0xFF3B82F6),
                              () => _refreshApp(),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeviceStatusItem({
    required IconData icon,
    required String label,
    required String status,
    required bool isActive,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isActive ? Colors.green.shade50 : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isActive ? Colors.green.shade200 : Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: isActive ? Colors.green.shade600 : Colors.grey.shade600,
            size: 20,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isActive ? Colors.green.shade800 : Colors.grey.shade800,
            ),
          ),
          Text(
            status,
            style: TextStyle(
              fontSize: 10,
              color: isActive ? Colors.green.shade600 : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSportModeCard(String sport, IconData icon, Color color, int index) {
    final isSelected = _selectedModeIndex == index;

    return InkWell(
      onTap: () {
        final newIndex = isSelected ? null : index;
        final modeString = newIndex?.toString() ?? 'none';
        _publishMode(modeString, newIndex);
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.white.withOpacity(0.2),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected ? [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ] : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected ? color : Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: isSelected ? [
                  BoxShadow(
                    color: color.withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ] : null,
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : color,
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              sport,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isSelected ? color : const Color(0xFF2D3748),
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            // Always reserve space for the "Active" badge to prevent overflow
            const SizedBox(height: 4),
            Container(
              height: 18, // Fixed height to prevent layout shifts
              alignment: Alignment.center,
              child: isSelected ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  AppLocalizations.of(context)?.active ?? 'Active',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ) : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusIndicator({
    required IconData icon,
    required String label,
    required bool isActive,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isActive
                ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
                : Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: isActive
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.onSurfaceVariant,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildEnhancedStatusIndicator({
    required IconData icon,
    required String label,
    required bool isActive,
    required Color activeColor,
    String? subtitle,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isActive
                  ? [activeColor.withOpacity(0.2), activeColor.withOpacity(0.1)]
                  : [Colors.grey.withOpacity(0.1), Colors.grey.withOpacity(0.05)],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isActive ? activeColor.withOpacity(0.3) : Colors.grey.withOpacity(0.2),
              width: 1,
            ),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: activeColor.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Icon(
            icon,
            color: isActive ? activeColor : Colors.grey,
            size: 28,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isActive ? activeColor : Colors.grey.shade600,
          ),
        ),
        if (subtitle != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              subtitle,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade500,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildGlassStatusIcon({
    required IconData icon,
    required String label,
    required bool isActive,
    required Color activeColor,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isActive
                  ? [activeColor.withOpacity(0.15), activeColor.withOpacity(0.08)]
                  : [Colors.grey.withOpacity(0.1), Colors.grey.withOpacity(0.05)],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isActive ? activeColor.withOpacity(0.2) : Colors.grey.withOpacity(0.15),
              width: 1,
            ),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: activeColor.withOpacity(0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          child: Icon(
            icon,
            color: isActive ? activeColor : Colors.grey.shade500,
            size: 20,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Real-time fitness performance monitoring',
          style: GoogleFonts.inter(
            fontSize: 14,
            color: Colors.white.withOpacity(0.5),
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildParametersPage() {
    final Map<String, dynamic> params = _latestParameters ?? {
      'steps': 0,
      'distance': 0.0,
      'maxSpeed': 0.0,
      'jumps': 0,
      'avgJumpHeight': 0.0,
      'sprints': 0,
      'sprintDistance': 0.0,
      'ballHits': 0,
      'avgBallHitForce': 0.0,
      'codCount': 0,
      'turns': 0,
      'mode': 'N/A',
    };

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF111827),
            Color(0xFF1F2937),
            Color(0xFF374151),
          ],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20), // Add bottom padding to prevent overflow
        child: Column(
          mainAxisSize: MainAxisSize.min, // Allow column to size itself to content
          children: [
            // Enhanced Hero Section
            Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF3B82F6),
                    Color(0xFF1D4ED8),
                  ],
                  stops: [0.0, 1.0],
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF3B82F6).withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withOpacity(0.1),
                      Colors.white.withOpacity(0.05),
                    ],
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Enhanced Activity Icon
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Icon(
                        _selectedModeIndex != null ? _getSportIcon(_sportModes[_selectedModeIndex!]) : Icons.sports,
                        color: Colors.white,
                        size: 48,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.liveTrackingActive,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _selectedModeIndex != null ? _sportModes[_selectedModeIndex!] : AppLocalizations.of(context)!.generalActivity,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                            color: Colors.black26,
                            offset: Offset(0, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),

                    // Enhanced Key Metrics
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildEnhancedHeroMetric(AppLocalizations.of(context)!.steps, params['steps'].toString(), Icons.directions_walk),
                          Container(
                            width: 1,
                            height: 60,
                            color: Colors.white.withOpacity(0.3),
                          ),
                          _buildEnhancedHeroMetric(AppLocalizations.of(context)!.distance, '${params['distance'].toStringAsFixed(1)}m', Icons.straighten),
                          Container(
                            width: 1,
                            height: 60,
                            color: Colors.white.withOpacity(0.3),
                          ),
                          _buildEnhancedHeroMetric(AppLocalizations.of(context)!.maxSpeed, '${params['maxSpeed'].toStringAsFixed(1)}m/s', Icons.speed),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Enhanced Activity Summary Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1F2937),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                  border: Border.all(
                    color: Colors.white.withOpacity(0.1),
                    width: 1,
                  ),
                ),
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF3B82F6).withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.analytics_outlined,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Flexible(
                          child: Text(
                            AppLocalizations.of(context)!.performanceMetrics,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: -0.5,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Enhanced Activity Grid - Using Column with fixed height cards
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: _buildCompactMetricCard(
                                AppLocalizations.of(context)!.jumps,
                                params['jumps'].toString(),
                                Icons.arrow_upward,
                                const Color(0xFF9F7AEA),
                                AppLocalizations.of(context)!.totalJumps,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Flexible(
                              child: _buildCompactMetricCard(
                                AppLocalizations.of(context)!.jumpHeight,
                                '${params['avgJumpHeight'].toStringAsFixed(2)}m',
                                Icons.height,
                                const Color(0xFF48BB78),
                                AppLocalizations.of(context)!.avgHeight,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Flexible(
                              child: _buildCompactMetricCard(
                                AppLocalizations.of(context)!.sprints,
                                params['sprints'].toString(),
                                Icons.run_circle,
                                const Color(0xFFF56565),
                                AppLocalizations.of(context)!.sprintCount,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Flexible(
                              child: _buildCompactMetricCard(
                                AppLocalizations.of(context)!.ballHits,
                                params['ballHits'].toString(),
                                Icons.sports_soccer,
                                const Color(0xFF4299E1),
                                AppLocalizations.of(context)!.ballContactsChart,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Flexible(
                              child: _buildCompactMetricCard(
                                AppLocalizations.of(context)!.directionChanges,
                                params['codCount'].toString(),
                                Icons.swap_calls,
                                const Color(0xFFED8936),
                                AppLocalizations.of(context)!.codEvents,
                                splitTitle: true,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Flexible(
                              child: _buildCompactMetricCard(
                                AppLocalizations.of(context)!.totalTurns,
                                params['turns'].toString(),
                                Icons.rotate_right,
                                const Color(0xFFF6AD55),
                                AppLocalizations.of(context)!.totalTurns.toLowerCase(),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Enhanced Quick Actions
            Container(
              margin: const EdgeInsets.all(20),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1F2937),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                  border: Border.all(
                    color: Colors.white.withOpacity(0.1),
                    width: 1,
                  ),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.quickActions,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _buildPremiumActionButton(
                            AppLocalizations.of(context)?.refreshData ?? 'Refresh Data',
                            Icons.refresh,
                            const Color(0xFF3B82F6),
                            () => _refreshData(),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildPremiumActionButton(
                            AppLocalizations.of(context)?.viewAnalytics ?? 'View Analytics',
                            Icons.show_chart,
                            const Color(0xFF48BB78),
                            () => setState(() => _currentIndex = 4),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20), // Reduced from 40 to prevent overflow
          ],
        ),
      ),
    );
  }

  Widget _buildEnhancedHeroMetric(String label, String value, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.25),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.white, size: 26),
        ),
        const SizedBox(height: 10),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                color: Colors.black26,
                offset: Offset(0, 1),
                blurRadius: 2,
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.9),
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildPremiumMetricCard(String title, String value, IconData icon, Color color, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: color.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(0.8)],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2D3748),
                    letterSpacing: -0.3,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A202C),
                letterSpacing: -0.5,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF718096),
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumActionButton(String label, IconData icon, Color color, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.9)],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        label: Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
      ),
    );
  }

  Widget _buildCompactMetricCard(String title, String value, IconData icon, Color color, String subtitle, {bool splitTitle = false}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.12),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: color.withOpacity(0.08),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(0.8)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.25),
                      blurRadius: 3,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: splitTitle ? const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Direction',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2D3748),
                        letterSpacing: -0.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Change',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2D3748),
                        letterSpacing: -0.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ) : Text(
                  title,
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2D3748),
                    letterSpacing: -0.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A202C),
                letterSpacing: -0.3,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF718096),
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildHeroMetric(String label, String value, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildModernMetricCard(String title, String value, IconData icon, Color color, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2D3748),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A202C),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 11,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(String label, IconData icon, Color color, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 0,
      ),
    );
  }

  Widget _buildKeyMetric(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailedMetricCard(String title, String value, String subtitle, IconData icon, Color color) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withOpacity(0.1),
              color.withOpacity(0.05),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 18),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 10,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInsightItem(String title, String description, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                description,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSetThresholdsPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Set Thresholds',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              labelText: 'Select Mode',
              border: OutlineInputBorder(),
            ),
            initialValue: _selectedThresholdMode,
            items: _sportModes
                .map((mode) => DropdownMenuItem(value: mode, child: Text(mode)))
                .toList(),
            onChanged: (val) => setState(() => _selectedThresholdMode = val),
          ),
          const SizedBox(height: 20),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              labelText: 'Select Threshold Type',
              border: OutlineInputBorder(),
            ),
            initialValue: _selectedThresholdType,
            items: _thresholdTypes
                .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                .toList(),
            onChanged: (val) => setState(() => _selectedThresholdType = val),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _thresholdValueController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Enter New Value',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _connectionStatus == 'Connected' ? _publishThreshold : null,
            child: const Text('Send Threshold Update'),
          ),
        ],
      ),
    );
  }

  Widget _buildViewThresholdsPage() {
    final thresholds = _currentThresholds;
    if (thresholds == null) {
      return const Center(
        child: Text(
          'No thresholds data received yet',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Current Thresholds',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              children: thresholds.entries.map((entry) {
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    title: Text(
                      entry.key,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: Text('${entry.value}'),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  /// --- Graphs Page Implementation ---

  // Helper method to calculate horizontal interval for chart grids
  double _calculateHorizontalInterval(List<FlSpot> spots) {
    if (spots.isEmpty) return 1.0;
    final maxY = spots.map((e) => e.y).reduce((a, b) => a > b ? a : b);
    final minY = spots.map((e) => e.y).reduce((a, b) => a < b ? a : b);
    final range = maxY - minY;
    return range > 0 ? range / 4 : 1.0;
  }

  // Helper to filter data based on selected date and filter type
  List<Map<String, dynamic>> _filterDataByDate(List<Map<String, dynamic>> data, DateTime selectedDate, String filter) {
    DateTime? parseTs(Map<String, dynamic> item) {
      try {
        return DateTime.parse(item['timestamp']);
      } catch (_) {
        return null;
      }
    }

    return data.where((item) {
      final ts = parseTs(item);
      if (ts == null) return false;
      if (filter == 'Day') {
        return ts.year == selectedDate.year && ts.month == selectedDate.month && ts.day == selectedDate.day;
      } else if (filter == 'Month') {
        return ts.year == selectedDate.year && ts.month == selectedDate.month;
      } else if (filter == 'Year') {
        return ts.year == selectedDate.year;
      }
      return false;
    }).toList();
  }

  Widget _buildGraphsPage() {
    List<Map<String, dynamic>> filteredData = _filterDataByDate(_receivedMessages, _selectedDate, _selectedFilter);

    // Sort ascending by timestamp for correct graph plotting
    filteredData.sort((a, b) {
      DateTime at = DateTime.parse(a['timestamp']);
      DateTime bt = DateTime.parse(b['timestamp']);
      return at.compareTo(bt);
    });

    // Prepare data for all metrics
    List<FlSpot> stepsSpots = [];
    List<FlSpot> distanceSpots = [];
    List<FlSpot> speedSpots = [];
    List<FlSpot> jumpsSpots = [];
    List<FlSpot> jumpHeightSpots = [];
    List<FlSpot> sprintsSpots = [];
    List<FlSpot> ballHitsSpots = [];
    List<FlSpot> codSpots = [];
    List<FlSpot> turnsSpots = [];

    for (int i = 0; i < filteredData.length; i++) {
      final point = filteredData[i];
      stepsSpots.add(FlSpot(i.toDouble(), (point['steps'] ?? 0).toDouble()));
      distanceSpots.add(FlSpot(i.toDouble(), (point['distance'] ?? 0.0)));
      speedSpots.add(FlSpot(i.toDouble(), (point['maxSpeed'] ?? 0.0)));
      jumpsSpots.add(FlSpot(i.toDouble(), (point['jumps'] ?? 0).toDouble()));
      jumpHeightSpots.add(FlSpot(i.toDouble(), (point['avgJumpHeight'] ?? 0.0)));
      sprintsSpots.add(FlSpot(i.toDouble(), (point['sprints'] ?? 0).toDouble()));
      ballHitsSpots.add(FlSpot(i.toDouble(), (point['ballHits'] ?? 0).toDouble()));
      codSpots.add(FlSpot(i.toDouble(), (point['codCount'] ?? 0).toDouble()));
      turnsSpots.add(FlSpot(i.toDouble(), (point['turns'] ?? 0).toDouble()));
    }

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF111827),
            Color(0xFF1F2937),
            Color(0xFF374151),
          ],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF3B82F6).withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.show_chart,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.performanceAnalytics,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          AppLocalizations.of(context)!.trackAthleticPerformance,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xE6FFFFFF),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Filters Section
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1F2937),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                  width: 1,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.timePeriod,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            AppLocalizations.of(context)?.filterOptions ?? 'Filter Options',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF3B82F6).withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ElevatedButton.icon(
                            onPressed: () async {
                              DateTime? pickedDate = await showDatePicker(
                                context: context,
                                initialDate: _selectedDate,
                                firstDate: DateTime(2020),
                                lastDate: DateTime.now(),
                                builder: (context, child) {
                                  return Theme(
                                    data: Theme.of(context).copyWith(
                                      colorScheme: const ColorScheme.dark(
                                        primary: Color(0xFF3B82F6),
                                        onPrimary: Colors.white,
                                        surface: Color(0xFF1F2937),
                                        onSurface: Colors.white,
                                      ),
                                    ),
                                    child: child!,
                                  );
                                },
                              );
                              if (pickedDate != null) {
                                setState(() {
                                  _selectedDate = pickedDate;
                                });
                              }
                            },
                            icon: const Icon(Icons.calendar_today, size: 18),
                            label: Text(
                              AppLocalizations.of(context)!.selectDate,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.3,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              shadowColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Movement & Activity Charts
            _buildChartSection(
              AppLocalizations.of(context)!.movementActivity,
              [
                _buildLineChart(
                  AppLocalizations.of(context)!.stepsOverTime,
                  stepsSpots,
                  const Color(0xFF2563EB),
                  AppLocalizations.of(context)?.stepsUnit ?? 'steps',
                  Icons.directions_walk,
                ),
                _buildLineChart(
                  AppLocalizations.of(context)!.distanceCovered,
                  distanceSpots,
                  const Color(0xFF059669),
                  AppLocalizations.of(context)?.metersUnit ?? 'meters',
                  Icons.straighten,
                ),
                _buildLineChart(
                  AppLocalizations.of(context)!.speedProfile,
                  speedSpots,
                  const Color(0xFFD97706),
                  AppLocalizations.of(context)?.speedUnit ?? 'm/s',
                  Icons.speed,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Athletic Performance Charts
            _buildChartSection(
              AppLocalizations.of(context)!.athleticPerformance,
              [
                _buildLineChart(
                  AppLocalizations.of(context)!.jumpActivity,
                  jumpsSpots,
                  const Color(0xFF7C3AED),
                  AppLocalizations.of(context)?.jumpsUnit ?? 'jumps',
                  Icons.arrow_upward,
                ),
                _buildLineChart(
                  AppLocalizations.of(context)!.jumpHeight,
                  jumpHeightSpots,
                  const Color(0xFF059669),
                  AppLocalizations.of(context)?.metersUnit ?? 'meters',
                  Icons.height,
                ),
                _buildLineChart(
                  AppLocalizations.of(context)!.sprintSessions,
                  sprintsSpots,
                  const Color(0xFFDC2626),
                  'sprints',
                  Icons.run_circle,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Game Analytics Charts
            _buildChartSection(
              AppLocalizations.of(context)!.gameAnalytics,
              [
                _buildLineChart(
                  AppLocalizations.of(context)!.ballContacts,
                  ballHitsSpots,
                  const Color(0xFF2563EB),
                  AppLocalizations.of(context)?.contactsUnit ?? 'contacts',
                  Icons.sports_soccer,
                ),
                _buildLineChart(
                  AppLocalizations.of(context)!.directionChanges,
                  codSpots,
                  const Color(0xFFD97706),
                  AppLocalizations.of(context)?.changesUnit ?? 'changes',
                  Icons.swap_calls,
                ),
                _buildLineChart(
                  AppLocalizations.of(context)!.turningActivity,
                  turnsSpots,
                  const Color(0xFFEA580C),
                  AppLocalizations.of(context)?.turnsUnit ?? 'turns',
                  Icons.rotate_right,
                ),
              ],
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildChartSection(String title, List<Widget> charts) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1F2937),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3B82F6).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.trending_up,
                    color: Color(0xFF3B82F6),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ...charts,
          ],
        ),
      ),
    );
  }

  Widget _buildLineChart(String title, List<FlSpot> spots, Color color, String unit, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 16),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2D3748),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  unit,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: spots.isNotEmpty
              ? LineChart(
                  LineChartData(
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: spots.isNotEmpty ? _calculateHorizontalInterval(spots) : 1.0,
                      getDrawingHorizontalLine: (value) => FlLine(
                        color: Colors.grey.withOpacity(0.2),
                        strokeWidth: 1,
                      ),
                    ),
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: spots.length > 10 ? spots.length / 5.0 : 1.0,
                          getTitlesWidget: (value, meta) {
                            int i = value.toInt();
                            if (i >= 0 && i < spots.length && i % (spots.length > 10 ? (spots.length ~/ 5) : 1) == 0) {
                              return Text(
                                '${i + 1}',
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF718096),
                                ),
                              );
                            }
                            return const Text('');
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 40,
                          getTitlesWidget: (value, meta) {
                            return Text(
                              value.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 10,
                                color: Color(0xFF718096),
                              ),
                            );
                          },
                        ),
                      ),
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    ),
                    borderData: FlBorderData(
                      show: true,
                      border: Border.all(
                        color: Colors.grey.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    lineBarsData: [
                      LineChartBarData(
                        spots: spots,
                        isCurved: true,
                        curveSmoothness: 0.3,
                        color: color,
                        barWidth: 3,
                        isStrokeCapRound: true,
                        dotData: FlDotData(
                          show: spots.length <= 20,
                          getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                            radius: 4,
                            color: color,
                            strokeWidth: 2,
                            strokeColor: Colors.white,
                          ),
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          color: color.withOpacity(0.1),
                          gradient: LinearGradient(
                            colors: [
                              color.withOpacity(0.2),
                              color.withOpacity(0.05),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ],
                    lineTouchData: LineTouchData(
                      touchTooltipData: LineTouchTooltipData(
                        getTooltipItems: (touchedSpots) {
                          return touchedSpots.map((spot) {
                            return LineTooltipItem(
                              '${spot.y.toStringAsFixed(2)} $unit',
                              const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            );
                          }).toList();
                        },
                        tooltipBgColor: color.withOpacity(0.9),
                        tooltipRoundedRadius: 8.0,
                      ),
                    ),
                  ),
                )
              : Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.grey.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.show_chart,
                          color: Colors.grey,
                          size: 48,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppLocalizations.of(context)?.noDataAvailable ?? 'No data available',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  /// --- Main Scaffold ---

  void _onTabTapped(int index) {
    setState(() => _currentIndex = index);
  }

  void _refreshData() {
    // Clear current data to show fresh data when it arrives
    setState(() {
      _receivedMessages.clear();
      _latestParameters = null;
    });

    // Show feedback that we're waiting for fresh data
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            '🔄 Refreshing data from tracker...',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
          backgroundColor: Colors.blue,
          duration: Duration(seconds: 2),
        ),
      );
    }

    // For web demo mode, reload demo data
    if (kIsWeb) {
      _loadDemoData();
    } else if (client.connectionStatus?.state == MqttConnectionState.connected) {
      // Send ping to request fresh data from ESP32
      _sendPing();
    }
  }

  void _refreshApp() async {
    if (!kIsWeb && (client.connectionStatus?.state == MqttConnectionState.connected ||
        client.connectionStatus?.state == MqttConnectionState.connecting)) {
      client.disconnect();
    }

    setState(() {
      _connectionStatus = kIsWeb ? 'Demo Mode (Web)' : 'Disconnected';
      _esp32Status = kIsWeb ? 'Demo' : 'Unknown';
      _batteryStatus = kIsWeb ? '85%' : 'Unknown';
      _receivedMessages.clear();
      _latestParameters = null;
      _selectedModeIndex = null;
      _currentThresholds = null;
      _selectedThresholdMode = null;
      _selectedThresholdType = null;
      _thresholdValueController.clear();
      _messageController.clear();
      _selectedFilter = 'Day';
      _selectedDate = DateTime.now();
    });

    if (!kIsWeb) {
      await Future.delayed(const Duration(milliseconds: 500));
      _initializeClient();
      _connectToMqtt();
    } else {
      // Web demo mode - reload demo data
      _loadDemoData();
    }
  }

  @override
  void dispose() {
    if (!kIsWeb) {
      client.disconnect();
    }
    _messageController.dispose();
    _thresholdValueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildConnectionModePage(),
      _buildParametersPage(),
      _buildSetThresholdsPage(),
      _buildViewThresholdsPage(),
      _buildGraphsPage(), // New graphs page
    ];

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1a1a2e), Color(0xFF16213e), Color(0xFF0f3460)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: SafeArea(
            child: Column(
              children: [
                // Top row with connection status and controls
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      // WiFi Button - Connect to MQTT Broker
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: _connectionStatus == 'Connected'
                                ? [Colors.green.shade400, Colors.green.shade600]
                                : [Colors.blue.shade400, Colors.blue.shade600],
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: (_connectionStatus == 'Connected' ? Colors.green : Colors.blue).withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: Icon(
                            _connectionStatus == 'Connected' ? Icons.wifi : Icons.wifi_off,
                            color: Colors.white,
                            size: 20,
                          ),
                          tooltip: 'Connect to MQTT Broker',
                          onPressed: _connectToMqtt,
                          splashColor: Colors.white.withOpacity(0.2),
                          highlightColor: Colors.white.withOpacity(0.1),
                          constraints: const BoxConstraints(
                            minWidth: 44,
                            minHeight: 44,
                          ),
                          padding: EdgeInsets.zero,
                        ),
                      ),

                      const SizedBox(width: 8),

                      // Device Button - Ping ESP32
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: _esp32Status.toLowerCase() == 'connected'
                                ? [Colors.green.shade400, Colors.green.shade600]
                                : [Colors.red.shade400, Colors.red.shade600],
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: (_esp32Status.toLowerCase() == 'connected' ? Colors.green : Colors.red).withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: Icon(
                            _esp32Status.toLowerCase() == 'connected' ? Icons.memory : Icons.memory_outlined,
                            color: Colors.white,
                            size: 20,
                          ),
                          tooltip: 'Ping ESP32 Device',
                          onPressed: _sendPing,
                          splashColor: Colors.white.withOpacity(0.2),
                          highlightColor: Colors.white.withOpacity(0.1),
                          constraints: const BoxConstraints(
                            minWidth: 44,
                            minHeight: 44,
                          ),
                          padding: EdgeInsets.zero,
                        ),
                      ),

                      const SizedBox(width: 8),

                      const Spacer(),

                      // Battery Indicator - Moved to right side
                      const BatteryIndicator(batteryLevel: 76),

                      const SizedBox(width: 8),

                      // Language Selector - Right side, no gradient
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: PopupMenuButton<String>(
                          tooltip: 'Change Language',
                          onSelected: (String languageCode) {
                            Provider.of<LanguageManager>(context, listen: false).setLanguage(languageCode);
                          },
                          itemBuilder: (BuildContext context) => [
                            PopupMenuItem<String>(
                              value: 'en',
                              child: Row(
                                children: [
                                  const Text('🇺🇸', style: TextStyle(fontSize: 16)),
                                  const SizedBox(width: 8),
                                  Text(AppLocalizations.of(context)?.english ?? 'English'),
                                ],
                              ),
                            ),
                            PopupMenuItem<String>(
                              value: 'es',
                              child: Row(
                                children: [
                                  const Text('🇪🇸', style: TextStyle(fontSize: 16)),
                                  const SizedBox(width: 8),
                                  Text(AppLocalizations.of(context)?.spanish ?? 'Español'),
                                ],
                              ),
                            ),
                          ],
                          child: Container(
                            constraints: const BoxConstraints(
                              minWidth: 44,
                              minHeight: 44,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.language,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  Provider.of<LanguageManager>(context).currentLocale.languageCode == 'en' ? 'EN' : 'ES',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.white.withOpacity(0.8),
                                  size: 16,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.wifi), label: AppLocalizations.of(context)?.connectionTab ?? 'Connection'),
          BottomNavigationBarItem(icon: const Icon(Icons.analytics), label: AppLocalizations.of(context)?.parametersTab ?? 'Parameters'),
          BottomNavigationBarItem(icon: const Icon(Icons.settings), label: AppLocalizations.of(context)?.setThresholdsTab ?? 'Set Thresholds'),
          BottomNavigationBarItem(icon: const Icon(Icons.list_alt), label: AppLocalizations.of(context)?.viewThresholdsTab ?? 'View Thresholds'),
          BottomNavigationBarItem(icon: const Icon(Icons.show_chart), label: AppLocalizations.of(context)?.graphsTab ?? 'Graphs'),
        ],
      ),
    );
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => LanguageManager(),
      child: const LanguageSelectionApp(),
    ),
  );
}
