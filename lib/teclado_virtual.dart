import 'package:flutter/material.dart';

class AdaVirtualKeyboard extends StatelessWidget {
  final Function(String) onKeyPressed;

  AdaVirtualKeyboard({super.key, required this.onKeyPressed});

  final List<List<String>> keys = [
    ['Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P'],
    ['A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L', 'Ñ'],
    ['Z', 'X', 'C', 'V', 'B', 'N', 'M', '?', 'BACKSPACE'],
    ['SPACE']
  ];

  @override
  Widget build(BuildContext context) {
    // Calculamos el ancho de la pantalla para que las teclas se adapten y sean muy grandes
    double screenWidth = MediaQuery.of(context).size.width;
    // Dividimos el 80% de la pantalla entre 11 para que quepan holgadamente 10 teclas
    double keyWidth = (screenWidth * 0.8) / 11; 
    double keyHeight = 80.0; // Hacemos las teclas mucho más altas (antes eran 50)

    return Column(
      children: keys.map((row) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 15.0), // Más separación vertical
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: row.map((keyLabel) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0), // Más separación horizontal
                child: _buildKey(keyLabel, keyWidth, keyHeight),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildKey(String label, double baseWidth, double baseHeight) {
    bool isSpecialKey = label == 'BACKSPACE' || label == 'SPACE';
    
    // Asignamos el ancho dependiendo de si es tecla normal, espacio o borrar
    double width = baseWidth;
    if (label == 'SPACE') width = baseWidth * 6; // Barra espaciadora muy ancha
    if (label == 'BACKSPACE') width = baseWidth * 1.5; // Botón de borrar un poco más ancho

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onKeyPressed(label),
        borderRadius: BorderRadius.circular(12), // Bordes más redondeados
        child: Container(
          width: width,
          height: baseHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSpecialKey ? const Color(0xFF475569) : const Color(0xFF334155),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF06B6D4).withOpacity(0.5), width: 2), // Borde cian sutil
            boxShadow: const [
              BoxShadow(
                color: Colors.black45, // Sombra para dar efecto de botón físico elevado
                blurRadius: 6,
                offset: Offset(0, 4),
              )
            ]
          ),
          child: label == 'BACKSPACE'
              ? const Icon(Icons.backspace, color: Colors.white, size: 36) // Icono más grande
              : Text(
                  label == 'SPACE' ? 'ESPACIO' : label,
                  style: const TextStyle(
                    color: Colors.white, 
                    fontSize: 32, // Letra gigante para accesibilidad
                    fontWeight: FontWeight.bold
                  ),
                ),
        ),
      ),
    );
  }
}