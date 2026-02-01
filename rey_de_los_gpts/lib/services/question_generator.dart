import 'dart:math';
import '../models/question.dart';

class QuestionGenerator {
  static final Random _random = Random();

  // Genera una pregunta basada en categoría y dificultad
  static Question generateQuestion(String category, int difficulty) {
    switch (category) {
      case 'algorithms':
        return _generateAlgorithmQuestion(difficulty);
      case 'data_structures':
        return _generateDataStructureQuestion(difficulty);
      case 'oop':
        return _generateOOPQuestion(difficulty);
      case 'databases':
        return _generateDatabaseQuestion(difficulty);
      case 'networks':
        return _generateNetworkQuestion(difficulty);
      case 'security':
        return _generateSecurityQuestion(difficulty);
      case 'ai_ml':
        return _generateAIMLQuestion(difficulty);
      case 'web_dev':
        return _generateWebDevQuestion(difficulty);
      default:
        return _generateAlgorithmQuestion(difficulty);
    }
  }

  static Question _generateAlgorithmQuestion(int difficulty) {
    final questions = [
      // Nivel 1
      if (difficulty <= 2) ...[
        Question(
          id: 'algo_${_random.nextInt(10000)}',
          category: 'algorithms',
          question: '¿Cuál es la complejidad temporal de buscar un elemento en un array ordenado usando búsqueda binaria?',
          options: ['O(n)', 'O(log n)', 'O(n²)', 'O(1)'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'La búsqueda binaria divide el espacio de búsqueda a la mitad en cada paso, resultando en O(log n).',
        ),
        Question(
          id: 'algo_${_random.nextInt(10000)}',
          category: 'algorithms',
          question: '¿Qué algoritmo de ordenamiento tiene complejidad O(n log n) en el caso promedio?',
          options: ['Bubble Sort', 'Merge Sort', 'Selection Sort', 'Insertion Sort'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'Merge Sort divide recursivamente el array y combina las partes ordenadas, logrando O(n log n).',
        ),
      ],
      // Nivel 3-4
      if (difficulty >= 3 && difficulty <= 4) ...[
        Question(
          id: 'algo_${_random.nextInt(10000)}',
          category: 'algorithms',
          question: '¿Cuál es el enfoque del algoritmo de Dijkstra?',
          options: ['Backtracking', 'Greedy', 'Divide y conquista', 'Programación dinámica'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'Dijkstra usa un enfoque greedy, eligiendo siempre el camino más corto disponible.',
        ),
        Question(
          id: 'algo_${_random.nextInt(10000)}',
          category: 'algorithms',
          question: '¿Qué estructura de datos usa DFS (Depth-First Search)?',
          options: ['Cola', 'Pila', 'Heap', 'Hash Table'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'DFS usa una pila (stack) para explorar en profundidad antes de retroceder.',
        ),
      ],
      // Nivel 5
      if (difficulty == 5) ...[
        Question(
          id: 'algo_${_random.nextInt(10000)}',
          category: 'algorithms',
          question: '¿Cuál es la complejidad espacial del algoritmo de Floyd-Warshall?',
          options: ['O(V)', 'O(V²)', 'O(V³)', 'O(E)'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'Floyd-Warshall requiere una matriz V×V para almacenar distancias entre todos los pares de vértices.',
        ),
      ],
    ];
    return questions[_random.nextInt(questions.length)];
  }

  static Question _generateDataStructureQuestion(int difficulty) {
    final questions = [
      if (difficulty <= 2) ...[
        Question(
          id: 'ds_${_random.nextInt(10000)}',
          category: 'data_structures',
          question: '¿Qué estructura de datos sigue el principio LIFO (Last In, First Out)?',
          options: ['Cola', 'Pila', 'Lista enlazada', 'Array'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'Una pila (stack) sigue LIFO: el último elemento en entrar es el primero en salir.',
        ),
        Question(
          id: 'ds_${_random.nextInt(10000)}',
          category: 'data_structures',
          question: '¿Cuál es la complejidad temporal de acceder a un elemento en un array por índice?',
          options: ['O(1)', 'O(n)', 'O(log n)', 'O(n²)'],
          correctAnswerIndex: 0,
          difficulty: difficulty,
          explanation: 'Acceder a un elemento en un array por índice es O(1) porque se calcula directamente su posición en memoria.',
        ),
      ],
      if (difficulty >= 3 && difficulty <= 4) ...[
        Question(
          id: 'ds_${_random.nextInt(10000)}',
          category: 'data_structures',
          question: '¿Qué estructura de datos es mejor para implementar una cola de prioridad?',
          options: ['Array', 'Lista enlazada', 'Heap', 'Hash Table'],
          correctAnswerIndex: 2,
          difficulty: difficulty,
          explanation: 'Un heap (montículo) permite insertar y extraer el elemento de mayor prioridad eficientemente.',
        ),
        Question(
          id: 'ds_${_random.nextInt(10000)}',
          category: 'data_structures',
          question: '¿Cuál es la altura de un árbol binario balanceado con n nodos?',
          options: ['O(n)', 'O(log n)', 'O(n²)', 'O(1)'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'En un árbol binario balanceado, la altura es logarítmica respecto al número de nodos.',
        ),
      ],
      if (difficulty == 5) ...[
        Question(
          id: 'ds_${_random.nextInt(10000)}',
          category: 'data_structures',
          question: '¿Qué tipo de árbol B garantiza un factor de ramificación mínimo?',
          options: ['B-Tree', 'B+ Tree', 'Red-Black Tree', 'AVL Tree'],
          correctAnswerIndex: 0,
          difficulty: difficulty,
          explanation: 'Los B-Trees garantizan un factor de ramificación mínimo, útil para sistemas de archivos y bases de datos.',
        ),
      ],
    ];
    return questions[_random.nextInt(questions.length)];
  }

  static Question _generateOOPQuestion(int difficulty) {
    final questions = [
      if (difficulty <= 2) ...[
        Question(
          id: 'oop_${_random.nextInt(10000)}',
          category: 'oop',
          question: '¿Qué principio de POO permite que una clase herede propiedades de otra?',
          options: ['Encapsulamiento', 'Herencia', 'Polimorfismo', 'Abstracción'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'La herencia permite que una clase derive características de otra clase base o padre.',
        ),
        Question(
          id: 'oop_${_random.nextInt(10000)}',
          category: 'oop',
          question: '¿Qué modificador de acceso hace que un miembro sea accesible solo dentro de su clase?',
          options: ['public', 'private', 'protected', 'internal'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'El modificador "private" restringe el acceso solo a la propia clase.',
        ),
      ],
      if (difficulty >= 3 && difficulty <= 4) ...[
        Question(
          id: 'oop_${_random.nextInt(10000)}',
          category: 'oop',
          question: '¿Qué patrón de diseño asegura que una clase tenga solo una instancia?',
          options: ['Factory', 'Singleton', 'Observer', 'Strategy'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'El patrón Singleton garantiza que solo exista una instancia de una clase en toda la aplicación.',
        ),
        Question(
          id: 'oop_${_random.nextInt(10000)}',
          category: 'oop',
          question: '¿Qué principio SOLID establece que una clase debe tener una única responsabilidad?',
          options: ['Open/Closed', 'Single Responsibility', 'Liskov Substitution', 'Dependency Inversion'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'El principio de Responsabilidad Única (SRP) establece que una clase debe tener una sola razón para cambiar.',
        ),
      ],
      if (difficulty == 5) ...[
        Question(
          id: 'oop_${_random.nextInt(10000)}',
          category: 'oop',
          question: '¿Qué patrón permite separar la construcción de un objeto complejo de su representación?',
          options: ['Abstract Factory', 'Builder', 'Prototype', 'Composite'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'El patrón Builder permite construir objetos complejos paso a paso, separando la construcción de la representación.',
        ),
      ],
    ];
    return questions[_random.nextInt(questions.length)];
  }

  static Question _generateDatabaseQuestion(int difficulty) {
    final questions = [
      if (difficulty <= 2) ...[
        Question(
          id: 'db_${_random.nextInt(10000)}',
          category: 'databases',
          question: '¿Qué comando SQL se usa para recuperar datos de una tabla?',
          options: ['INSERT', 'SELECT', 'UPDATE', 'DELETE'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'SELECT es el comando SQL usado para consultar y recuperar datos de una base de datos.',
        ),
        Question(
          id: 'db_${_random.nextInt(10000)}',
          category: 'databases',
          question: '¿Qué es una clave primaria (Primary Key)?',
          options: ['Una clave externa', 'Un identificador único para cada registro', 'Un índice', 'Una restricción'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'Una clave primaria identifica de forma única cada registro en una tabla.',
        ),
      ],
      if (difficulty >= 3 && difficulty <= 4) ...[
        Question(
          id: 'db_${_random.nextInt(10000)}',
          category: 'databases',
          question: '¿Qué nivel de normalización elimina dependencias transitivas?',
          options: ['1NF', '2NF', '3NF', '4NF'],
          correctAnswerIndex: 2,
          difficulty: difficulty,
          explanation: 'La tercera forma normal (3NF) elimina las dependencias transitivas entre atributos no clave.',
        ),
        Question(
          id: 'db_${_random.nextInt(10000)}',
          category: 'databases',
          question: '¿Qué tipo de JOIN devuelve todas las filas cuando hay coincidencia en alguna tabla?',
          options: ['INNER JOIN', 'LEFT JOIN', 'RIGHT JOIN', 'FULL OUTER JOIN'],
          correctAnswerIndex: 3,
          difficulty: difficulty,
          explanation: 'FULL OUTER JOIN devuelve todas las filas de ambas tablas, con NULL donde no hay coincidencias.',
        ),
      ],
      if (difficulty == 5) ...[
        Question(
          id: 'db_${_random.nextInt(10000)}',
          category: 'databases',
          question: '¿Qué propiedad ACID garantiza que todas las operaciones de una transacción se completen o ninguna?',
          options: ['Atomicity', 'Consistency', 'Isolation', 'Durability'],
          correctAnswerIndex: 0,
          difficulty: difficulty,
          explanation: 'Atomicity (Atomicidad) asegura que una transacción es todo o nada.',
        ),
      ],
    ];
    return questions[_random.nextInt(questions.length)];
  }

  static Question _generateNetworkQuestion(int difficulty) {
    final questions = [
      if (difficulty <= 2) ...[
        Question(
          id: 'net_${_random.nextInt(10000)}',
          category: 'networks',
          question: '¿Qué protocolo se usa para transferir páginas web?',
          options: ['FTP', 'HTTP', 'SMTP', 'SSH'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'HTTP (Hypertext Transfer Protocol) es el protocolo usado para transferir páginas web.',
        ),
        Question(
          id: 'net_${_random.nextInt(10000)}',
          category: 'networks',
          question: '¿Qué capa del modelo OSI maneja el enrutamiento?',
          options: ['Física', 'Enlace', 'Red', 'Transporte'],
          correctAnswerIndex: 2,
          difficulty: difficulty,
          explanation: 'La capa de Red (Layer 3) es responsable del enrutamiento de paquetes.',
        ),
      ],
      if (difficulty >= 3 && difficulty <= 4) ...[
        Question(
          id: 'net_${_random.nextInt(10000)}',
          category: 'networks',
          question: '¿Qué mecanismo usa TCP para garantizar la entrega confiable?',
          options: ['Checksum', 'ACK/NACK', 'Time-to-Live', 'Broadcast'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'TCP usa mensajes de ACK (acknowledgment) y retransmisiones para garantizar la entrega.',
        ),
        Question(
          id: 'net_${_random.nextInt(10000)}',
          category: 'networks',
          question: '¿Qué código de estado HTTP indica que un recurso se ha creado exitosamente?',
          options: ['200 OK', '201 Created', '204 No Content', '301 Moved Permanently'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: '201 Created indica que la solicitud ha tenido éxito y se ha creado un nuevo recurso.',
        ),
      ],
      if (difficulty == 5) ...[
        Question(
          id: 'net_${_random.nextInt(10000)}',
          category: 'networks',
          question: '¿Qué algoritmo usa BGP para evitar bucles de enrutamiento?',
          options: ['Split Horizon', 'Path Vector', 'Link State', 'Distance Vector'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'BGP usa Path Vector, manteniendo la ruta completa para detectar y evitar bucles.',
        ),
      ],
    ];
    return questions[_random.nextInt(questions.length)];
  }

  static Question _generateSecurityQuestion(int difficulty) {
    final questions = [
      if (difficulty <= 2) ...[
        Question(
          id: 'sec_${_random.nextInt(10000)}',
          category: 'security',
          question: '¿Qué es un ataque de fuerza bruta?',
          options: ['Inyección SQL', 'Probar todas las combinaciones posibles', 'Interceptar comunicaciones', 'Engañar al usuario'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'Un ataque de fuerza bruta intenta todas las combinaciones posibles hasta encontrar la correcta.',
        ),
        Question(
          id: 'sec_${_random.nextInt(10000)}',
          category: 'security',
          question: '¿Qué protocolo encripta las comunicaciones web?',
          options: ['HTTP', 'HTTPS', 'FTP', 'SMTP'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'HTTPS usa TLS/SSL para encriptar las comunicaciones entre cliente y servidor.',
        ),
      ],
      if (difficulty >= 3 && difficulty <= 4) ...[
        Question(
          id: 'sec_${_random.nextInt(10000)}',
          category: 'security',
          question: '¿Qué tipo de cifrado usa la misma clave para cifrar y descifrar?',
          options: ['Asimétrico', 'Simétrico', 'Hash', 'Híbrido'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'El cifrado simétrico usa la misma clave secreta para ambas operaciones (ej: AES).',
        ),
        Question(
          id: 'sec_${_random.nextInt(10000)}',
          category: 'security',
          question: '¿Qué ataque explota vulnerabilidades en la entrada de usuario?',
          options: ['DoS', 'XSS', 'Phishing', 'Man in the Middle'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'XSS (Cross-Site Scripting) inyecta código malicioso a través de entradas no validadas.',
        ),
      ],
      if (difficulty == 5) ...[
        Question(
          id: 'sec_${_random.nextInt(10000)}',
          category: 'security',
          question: '¿Qué técnica de cifrado usa RSA?',
          options: ['Cifrado simétrico', 'Cifrado asimétrico', 'Hashing', 'Codificación Base64'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'RSA es un algoritmo de cifrado asimétrico que usa un par de claves (pública y privada).',
        ),
      ],
    ];
    return questions[_random.nextInt(questions.length)];
  }

  static Question _generateAIMLQuestion(int difficulty) {
    final questions = [
      if (difficulty <= 2) ...[
        Question(
          id: 'ai_${_random.nextInt(10000)}',
          category: 'ai_ml',
          question: '¿Qué significa GPT en el contexto de IA?',
          options: ['General Purpose Technology', 'Generative Pre-trained Transformer', 'Graph Processing Tool', 'Global Pattern Testing'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'GPT significa Generative Pre-trained Transformer, un tipo de modelo de lenguaje.',
        ),
        Question(
          id: 'ai_${_random.nextInt(10000)}',
          category: 'ai_ml',
          question: '¿Qué tipo de aprendizaje usa datos etiquetados?',
          options: ['No supervisado', 'Supervisado', 'Por refuerzo', 'Semi-supervisado'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'El aprendizaje supervisado usa conjuntos de datos con etiquetas conocidas para entrenar modelos.',
        ),
      ],
      if (difficulty >= 3 && difficulty <= 4) ...[
        Question(
          id: 'ai_${_random.nextInt(10000)}',
          category: 'ai_ml',
          question: '¿Qué función de activación es más común en redes neuronales modernas?',
          options: ['Sigmoid', 'Tanh', 'ReLU', 'Linear'],
          correctAnswerIndex: 2,
          difficulty: difficulty,
          explanation: 'ReLU (Rectified Linear Unit) es la más común por su simplicidad y eficacia en evitar el problema del gradiente desvaneciente.',
        ),
        Question(
          id: 'ai_${_random.nextInt(10000)}',
          category: 'ai_ml',
          question: '¿Qué técnica ayuda a prevenir el sobreajuste (overfitting)?',
          options: ['Aumentar capas', 'Dropout', 'Más datos de entrenamiento', 'Aumentar epochs'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'Dropout desactiva aleatoriamente neuronas durante el entrenamiento, previniendo sobreajuste.',
        ),
      ],
      if (difficulty == 5) ...[
        Question(
          id: 'ai_${_random.nextInt(10000)}',
          category: 'ai_ml',
          question: '¿Qué arquitectura usa mecanismos de atención para procesar secuencias?',
          options: ['CNN', 'RNN', 'Transformer', 'GAN'],
          correctAnswerIndex: 2,
          difficulty: difficulty,
          explanation: 'Los Transformers usan mecanismos de self-attention para procesar secuencias en paralelo.',
        ),
      ],
    ];
    return questions[_random.nextInt(questions.length)];
  }

  static Question _generateWebDevQuestion(int difficulty) {
    final questions = [
      if (difficulty <= 2) ...[
        Question(
          id: 'web_${_random.nextInt(10000)}',
          category: 'web_dev',
          question: '¿Qué etiqueta HTML se usa para crear un hipervínculo?',
          options: ['<link>', '<a>', '<href>', '<url>'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'La etiqueta <a> (anchor) se usa para crear hipervínculos en HTML.',
        ),
        Question(
          id: 'web_${_random.nextInt(10000)}',
          category: 'web_dev',
          question: '¿Qué propiedad CSS se usa para cambiar el color de fondo?',
          options: ['color', 'background-color', 'bg-color', 'bgcolor'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'background-color es la propiedad CSS estándar para definir el color de fondo.',
        ),
      ],
      if (difficulty >= 3 && difficulty <= 4) ...[
        Question(
          id: 'web_${_random.nextInt(10000)}',
          category: 'web_dev',
          question: '¿Qué método HTTP es idempotente?',
          options: ['POST', 'PUT', 'PATCH', 'Todos'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'PUT es idempotente: múltiples llamadas idénticas producen el mismo resultado.',
        ),
        Question(
          id: 'web_${_random.nextInt(10000)}',
          category: 'web_dev',
          question: '¿Qué hook de React se usa para efectos secundarios?',
          options: ['useState', 'useEffect', 'useContext', 'useReducer'],
          correctAnswerIndex: 1,
          difficulty: difficulty,
          explanation: 'useEffect se usa para manejar efectos secundarios como llamadas API o suscripciones.',
        ),
      ],
      if (difficulty == 5) ...[
        Question(
          id: 'web_${_random.nextInt(10000)}',
          category: 'web_dev',
          question: '¿Qué patrón arquitectónico separa la UI de la lógica de negocio?',
          options: ['MVC', 'Singleton', 'Factory', 'Observer'],
          correctAnswerIndex: 0,
          difficulty: difficulty,
          explanation: 'MVC (Model-View-Controller) separa la aplicación en tres componentes interconectados.',
        ),
      ],
    ];
    return questions[_random.nextInt(questions.length)];
  }
}
