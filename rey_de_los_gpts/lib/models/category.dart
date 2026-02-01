class GameCategory {
  final String id;
  final String name;
  final String icon;
  final String description;
  final int color;

  GameCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.description,
    required this.color,
  });
}

// Categorías de programación
final List<GameCategory> programmingCategories = [
  GameCategory(
    id: 'algorithms',
    name: 'Algoritmos',
    icon: '🧮',
    description: 'Complejidad, búsqueda, ordenamiento',
    color: 0xFF4CAF50,
  ),
  GameCategory(
    id: 'data_structures',
    name: 'Estructuras de Datos',
    icon: '📊',
    description: 'Arrays, listas, árboles, grafos',
    color: 0xFF2196F3,
  ),
  GameCategory(
    id: 'oop',
    name: 'POO',
    icon: '🎯',
    description: 'Clases, herencia, polimorfismo',
    color: 0xFF9C27B0,
  ),
  GameCategory(
    id: 'databases',
    name: 'Bases de Datos',
    icon: '💾',
    description: 'SQL, NoSQL, normalización',
    color: 0xFFFF9800,
  ),
  GameCategory(
    id: 'networks',
    name: 'Redes',
    icon: '🌐',
    description: 'Protocolos, HTTP, TCP/IP',
    color: 0xFFF44336,
  ),
  GameCategory(
    id: 'security',
    name: 'Seguridad',
    icon: '🔒',
    description: 'Criptografía, autenticación',
    color: 0xFF607D8B,
  ),
  GameCategory(
    id: 'ai_ml',
    name: 'IA & ML',
    icon: '🤖',
    description: 'Machine Learning, GPT, redes neuronales',
    color: 0xFF00BCD4,
  ),
  GameCategory(
    id: 'web_dev',
    name: 'Desarrollo Web',
    icon: '🌍',
    description: 'HTML, CSS, JavaScript, frameworks',
    color: 0xFF8BC34A,
  ),
];
