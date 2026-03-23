import 'package:flutter/material.dart';
import 'dart:async'; 
import 'tramites_modal.dart';
import 'horarios_modal.dart';
import 'teclado_virtual.dart'; // <--- Importamos nuestro nuevo teclado accesible

void main() {
  runApp(const AdaKioskApp());
}

class AdaKioskApp extends StatelessWidget {
  const AdaKioskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kiosco ADA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A), 
        primaryColor: const Color(0xFF06B6D4), 
        useMaterial3: true,
        fontFamily: 'Roboto', 
      ),
      home: const AdaMainScreen(),
    );
  }
}

class AdaMainScreen extends StatefulWidget {
  const AdaMainScreen({super.key});

  @override
  State<AdaMainScreen> createState() => _AdaMainScreenState();
}

class _AdaMainScreenState extends State<AdaMainScreen> {
  bool _isListening = false;
  bool _isEnglish = false; 
  String _subtitleText = "Toca el botón o di 'Hola ADA' para empezar...";
  
  late Timer _timer;
  DateTime _currentTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _currentTime = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel(); 
    super.dispose();
  }

  String get _formattedTime {
    return "${_currentTime.hour.toString().padLeft(2, '0')}:${_currentTime.minute.toString().padLeft(2, '0')}:${_currentTime.second.toString().padLeft(2, '0')}";
  }

  String get _formattedDate {
    return "${_currentTime.day.toString().padLeft(2, '0')}/${_currentTime.month.toString().padLeft(2, '0')}/${_currentTime.year}";
  }

  void _toggleListening() {
    setState(() {
      _isListening = !_isListening;
      if (_isListening) {
        _subtitleText = _isEnglish 
            ? "Listening... How can I help you?" 
            : "Escuchando... ¿En qué te puedo ayudar?";
      } else {
        _subtitleText = _isEnglish 
            ? "Tap the button or say 'Hi ADA' to start..." 
            : "Toca el botón o di 'Hola ADA' para empezar...";
      }
    });
  }

  void _toggleLanguage() {
    setState(() {
      _isEnglish = !_isEnglish;
      if (!_isListening) {
         _subtitleText = _isEnglish 
            ? "Tap the button or say 'Hi ADA' to start..." 
            : "Toca el botón o di 'Hola ADA' para empezar...";
      } else {
         _subtitleText = _isEnglish 
            ? "Listening... How can I help you?" 
            : "Escuchando... ¿En qué te puedo ayudar?";
      }
    });
  }

  // --- MODALES ---

  void _showTecladoModal() {
    TextEditingController textController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateModal) {
          return AlertDialog(
            backgroundColor: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: Color(0xFF06B6D4), width: 2),
            ),
            title: Row(
              children: [
                const Icon(Icons.keyboard, color: Color(0xFF06B6D4), size: 36),
                const SizedBox(width: 15),
                Text(
                  _isEnglish ? 'Type your question' : 'Escribe tu pregunta', 
                  style: const TextStyle(color: Colors.white, fontSize: 26) // Título más grande
                ),
              ],
            ),
            content: SizedBox(
              // Hacemos el modal gigante (90% de la pantalla) para que el teclado luzca
              width: MediaQuery.of(context).size.width * 0.9, 
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: textController,
                    readOnly: true, 
                    showCursor: true, 
                    style: const TextStyle(color: Colors.white, fontSize: 32), // Letra de lo que escribe más grande
                    decoration: InputDecoration(
                      hintText: _isEnglish ? "E.g. Where is building 500?" : "Ej. ¿Dónde está el edificio 500?",
                      hintStyle: const TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFF0F172A),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20), // Campo de texto más "gordo"
                    ),
                  ),
                  const SizedBox(height: 30), // Más separación entre texto y teclado
                  
                  // AQUI MANDAMOS A LLAMAR A NUESTRO TECLADO EXTERNO
                  AdaVirtualKeyboard(
                    onKeyPressed: (key) {
                      setStateModal(() {
                        if (key == 'BACKSPACE') {
                          if (textController.text.isNotEmpty) {
                            textController.text = textController.text.substring(0, textController.text.length - 1);
                          }
                        } else if (key == 'SPACE') {
                          textController.text += ' ';
                        } else {
                          textController.text += key;
                        }
                      });
                    },
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  _isEnglish ? 'Cancel' : 'Cancelar', 
                  style: const TextStyle(color: Colors.grey, fontSize: 22)
                ),
              ),
              const SizedBox(width: 20), // Separación entre botones
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    _subtitleText = _isEnglish ? "Thinking..." : "Pensando...";
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF06B6D4),
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20), // Botón enviar más grande
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  _isEnglish ? 'Send' : 'Enviar', 
                  style: const TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold)
                ),
              ),
            ],
          );
        }
      ),
    );
  }

  void _showMapaModal() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: Text(_isEnglish ? 'Campus Map' : 'Mapa del Campus', style: const TextStyle(color: Colors.white)),
        content: SizedBox(
          width: MediaQuery.of(context).size.width * 0.8, 
          height: MediaQuery.of(context).size.height * 0.6,
          child: InteractiveViewer(
            panEnabled: true, 
            minScale: 1.0,
            maxScale: 4.0, 
            child: Image.asset(
              'assets/mapa.jpg', 
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const Center(child: Text("Error: Imagen no encontrada")),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(_isEnglish ? 'Close' : 'Cerrar', style: const TextStyle(color: Color(0xFF06B6D4), fontSize: 18)),
          ),
        ],
      ),
    );
  }

  void _showCalendarioModal() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: Text(_isEnglish ? 'Academic Calendar' : 'Calendario Académico', style: const TextStyle(color: Colors.white)),
        content: SizedBox(
          width: MediaQuery.of(context).size.width * 0.8, 
          height: MediaQuery.of(context).size.height * 0.6,
          child: InteractiveViewer(
            panEnabled: true, 
            minScale: 1.0,
            maxScale: 4.0, 
            child: Image.asset(
              'assets/calendario.jpeg', 
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const Center(child: Text("Error: Imagen de calendario no encontrada")),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(_isEnglish ? 'Close' : 'Cerrar', style: const TextStyle(color: Color(0xFF06B6D4), fontSize: 18)),
          ),
        ],
      ),
    );
  }

  void _showTramitesModal() {
    showDialog(
      context: context,
      builder: (context) => TramitesModal(), 
    );
  }

  void _showHorariosModal() {
    showDialog(
      context: context,
      builder: (context) => HorariosModal(), 
    );
  }

  void _showAyudaModal() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: Row(
          children: [
            const Icon(Icons.info_outline, color: Color(0xFF06B6D4)),
            const SizedBox(width: 10),
            Text(_isEnglish ? 'About the Project' : 'Acerca del Proyecto', style: const TextStyle(color: Colors.white)),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nombre del Proyecto:', style: TextStyle(color: Colors.grey, fontSize: 14)),
            Text('Kiosco ADA (Asistente Digital Académica)', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 15),
            Text('Desarrollado por el equipo:', style: TextStyle(color: Colors.grey, fontSize: 14)),
            Text('OuroCore', style: TextStyle(color: Color(0xFF06B6D4), fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 15),
            Text('Integrantes:', style: TextStyle(color: Colors.grey, fontSize: 14)),
            Text('• Andre Urrea\n• Brian Tellez', style: TextStyle(color: Colors.white, fontSize: 18)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(_isEnglish ? 'Close' : 'Cerrar', style: const TextStyle(color: Color(0xFF06B6D4), fontSize: 18)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // --- CABECERA ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.school, color: Color(0xFF06B6D4), size: 40),
                      const SizedBox(width: 16),
                      const Text(
                        'ADA',
                        style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _isEnglish ? '| Digital Academic Assistant' : '| Asistente Digital Académica',
                        style: const TextStyle(fontSize: 20, color: Colors.grey),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      // --- SWITCH DE IDIOMA ---
                      GestureDetector(
                        onTap: _toggleLanguage,
                        child: Container(
                          width: 80,
                          height: 35,
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFF475569)),
                          ),
                          child: Stack(
                            children: [
                              AnimatedAlign(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                alignment: _isEnglish ? Alignment.centerRight : Alignment.centerLeft,
                                child: Container(
                                  width: 40,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF06B6D4),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Center(
                                    child: Text(
                                      'ES',
                                      style: TextStyle(
                                        color: !_isEnglish ? Colors.black : Colors.grey,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Center(
                                    child: Text(
                                      'EN',
                                      style: TextStyle(
                                        color: _isEnglish ? Colors.black : Colors.grey,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 30),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            _formattedTime,
                            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          Text(
                            _formattedDate,
                            style: const TextStyle(fontSize: 18, color: Color(0xFF06B6D4)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              
              const Spacer(),

              // --- ÁREA CENTRAL (BOTÓN DE MICRÓFONO) ---
              GestureDetector(
                onTap: _toggleListening,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: _isListening ? 220 : 200,
                  width: _isListening ? 220 : 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _isListening 
                        ? const Color(0xFF06B6D4).withOpacity(0.2) 
                        : const Color(0xFF1E293B),
                    border: Border.all(
                      color: _isListening ? const Color(0xFF06B6D4) : const Color(0xFF475569),
                      width: _isListening ? 4 : 2,
                    ),
                    boxShadow: _isListening
                        ? [
                            BoxShadow(
                              color: const Color(0xFF06B6D4).withOpacity(0.5),
                              blurRadius: 30,
                              spreadRadius: 10,
                            )
                          ]
                        : [],
                  ),
                  child: Icon(
                    Icons.mic,
                    size: 80,
                    color: _isListening ? const Color(0xFF06B6D4) : Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // --- BOTÓN DE TECLADO VIRTUAL ---
              TextButton.icon(
                onPressed: _showTecladoModal,
                icon: const Icon(Icons.keyboard, color: Colors.grey),
                label: Text(
                  _isEnglish ? 'Type instead' : 'Escribir con teclado',
                  style: const TextStyle(color: Colors.grey, fontSize: 18, decoration: TextDecoration.underline),
                ),
              ),

              const SizedBox(height: 20),

              // --- ÁREA DE SUBTÍTULOS ---
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF475569)),
                ),
                child: Text(
                  _subtitleText,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: _isListening ? 28 : 24,
                    color: _isListening ? Colors.white : Colors.grey,
                    fontStyle: _isListening ? FontStyle.italic : FontStyle.normal,
                  ),
                ),
              ),

              const Spacer(),

              // --- BOTONES DE ACCIÓN RÁPIDA ---
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 20, 
                runSpacing: 20, 
                children: [
                  _buildQuickActionButton(Icons.map, _isEnglish ? "Campus Map" : "Mapa del Campus", _showMapaModal),
                  _buildQuickActionButton(Icons.calendar_today, _isEnglish ? "Calendar" : "Calendario", _showCalendarioModal),
                  _buildQuickActionButton(Icons.document_scanner, _isEnglish ? "Procedures" : "Trámites", _showTramitesModal),
                  _buildQuickActionButton(Icons.calendar_month, _isEnglish ? "Schedules" : "Horarios", _showHorariosModal),
                  _buildQuickActionButton(Icons.help_outline, _isEnglish ? "Help" : "Ayuda", _showAyudaModal),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionButton(IconData icon, String label, VoidCallback onTap) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: Colors.white),
      label: Text(
        label,
        style: const TextStyle(fontSize: 18, color: Colors.white),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF1E293B),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: const BorderSide(color: Color(0xFF475569)),
        ),
      ),
    );
  }
}