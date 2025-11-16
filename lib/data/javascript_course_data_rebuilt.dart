import 'package:pylearn/models/achievement.dart';
import 'package:pylearn/providers/app_provider.dart';

import '../models/module.dart';
import '../models/lesson.dart';

class JavaScriptCourseDataRebuilt {
  static List<Module> getModules() {
    return [
      Module(
        id: 'mod_js_basics',
        title: 'JavaScript Básico',
        description: 'Aprenda os fundamentos do JavaScript',
        icon: '📒',
        orderIndex: 0,
        difficulty: ModuleDifficulty.beginner,
        lessonIds: [
          'les_js_hello',
          'les_js_variables',
          'les_js_data_types',
          'les_js_operators'
        ],
        totalXp: 200,
        course: AvailableCourse.javascript,
      ),
      Module(
        id: 'mod_js_control',
        title: 'Estruturas de Controle',
        description: 'Condicionais e laços de repetição',
        icon: '🔀',
        orderIndex: 1,
        difficulty: ModuleDifficulty.beginner,
        lessonIds: ['les_js_if_else', 'les_js_for_loop', 'les_js_while_loop'],
        totalXp: 150,
        course: AvailableCourse.javascript,
      ),
    ];
  }

  static List<Lesson> getLessons() {
    return [
      // Módulo 1: JavaScript Básico
      Lesson(
        id: 'les_js_hello',
        moduleId: 'mod_js_basics',
        title: 'Olá, JavaScript!',
        description: 'Seu primeiro programa em JavaScript',
        orderIndex: 0,
        xpReward: 50,
        type: LessonType.theory,
        exercises: [
          Exercise(
            id: 'ex_js_hello_1',
            lessonId: 'les_js_hello',
            question: 'Qual é a forma correta de exibir "Hello World" em um console de navegador?',
            type: ExerciseType.multipleChoice,
            options: ['print("Hello World")', 'console.log("Hello World")', 'alert("Hello World")', 'document.write("Hello World")'],
            correctAnswer: 'console.log("Hello World")',
            explanation: 'A função console.log() é o método padrão para depuração e exibição de mensagens no console do navegador ou Node.js.',
          ),
          Exercise(
            id: 'ex_js_hello_2',
            lessonId: 'les_js_hello',
            question: 'Em JavaScript, o ponto e vírgula (;) é obrigatório no final de cada instrução.',
            type: ExerciseType.trueOrFalse,
            options: ['Verdadeiro', 'Falso'],
            correctAnswer: 'Falso',
            explanation: 'Embora seja uma boa prática, o JavaScript possui um recurso chamado Inserção Automática de Ponto e Vírgula (ASI), tornando-o opcional na maioria dos casos.',
          ),
        ],
      ),
      Lesson(
        id: 'les_js_variables',
        moduleId: 'mod_js_basics',
        title: 'Variáveis em JS',
        description: 'Armazenando dados com let, const e var',
        orderIndex: 1,
        xpReward: 50,
        type: LessonType.practice,
        exercises: [
          Exercise(
            id: 'ex_js_var_1',
            lessonId: 'les_js_variables',
            question: 'Qual palavra-chave é a forma moderna e recomendada para declarar uma variável que pode ter seu valor reatribuído?',
            type: ExerciseType.multipleChoice,
            options: ['var', 'const', 'let', 'static'],
            correctAnswer: 'let',
            explanation: 'A palavra-chave `let` introduzida no ES6 é a forma preferida para variáveis que podem ser reatribuídas, pois possui escopo de bloco.',
          ),
          Exercise(
            id: 'ex_js_var_2',
            lessonId: 'les_js_variables',
            question: 'A palavra-chave `const` impede que o valor de uma variável seja alterado após a inicialização.',
            type: ExerciseType.trueOrFalse,
            options: ['Verdadeiro', 'Falso'],
            correctAnswer: 'Verdadeiro',
            explanation: 'Variáveis declaradas com `const` são constantes e não podem ser reatribuídas. Para objetos e arrays, o conteúdo pode ser alterado, mas a referência não.',
          ),
        ],
      ),
      Lesson(
        id: 'les_js_data_types',
        moduleId: 'mod_js_basics',
        title: 'Tipos de Dados',
        description: 'Strings, Numbers, Booleans e mais',
        orderIndex: 2,
        xpReward: 50,
        type: LessonType.theory,
        exercises: [
          Exercise(
            id: 'ex_js_types_1',
            lessonId: 'les_js_data_types',
            question: 'Qual operador é usado para verificar o tipo de dado de uma variável em JavaScript?',
            type: ExerciseType.multipleChoice,
            options: ['typeOf', 'typeof', 'dataType', 'checkType'],
            correctAnswer: 'typeof',
            explanation: 'O operador `typeof` retorna uma string indicando o tipo de dado do operando.',
          ),
          Exercise(
            id: 'ex_js_types_2',
            lessonId: 'les_js_data_types',
            question: 'Qual tipo de dado representa a ausência intencional de qualquer valor ou objeto?',
            type: ExerciseType.multipleChoice,
            options: ['undefined', 'void', 'null', 'NaN'],
            correctAnswer: 'null',
            explanation: 'O valor `null` é um literal que representa a ausência intencional de qualquer valor. `undefined` significa que uma variável foi declarada, mas ainda não recebeu um valor.',
          ),
        ],
      ),
      Lesson(
        id: 'les_js_operators',
        moduleId: 'mod_js_basics',
        title: 'Operadores',
        description: 'Aritméticos, de Comparação e Lógicos',
        orderIndex: 3,
        xpReward: 50,
        type: LessonType.practice,
        exercises: [
          Exercise(
            id: 'ex_js_op_1',
            lessonId: 'les_js_operators',
            question: 'Qual operador de comparação verifica se dois valores são iguais EM VALOR E TIPO?',
            type: ExerciseType.multipleChoice,
            options: ['==', '!=', '===', '!=='],
            correctAnswer: '===',
            explanation: 'O operador de igualdade estrita (`===`) compara valor e tipo, enquanto `==` compara apenas o valor (com coerção de tipo).',
          ),
          Exercise(
            id: 'ex_js_op_2',
            lessonId: 'les_js_operators',
            question: 'Complete o código para que a variável `resultado` seja `true`: `const resultado = 5 ___ 3;`',
            type: ExerciseType.fillInCode,
            options: [],
            correctAnswer: '> (ou qualquer operador que resulte em true, como !=, !==, >=)',
            codeTemplate: 'const resultado = 5 ___ 3;',
            explanation: 'O operador `>` (maior que) resulta em `true` porque 5 é maior que 3.',
          ),
        ],
      ),
      // Módulo 2: Estruturas de Controle
      Lesson(
        id: 'les_js_if_else',
        moduleId: 'mod_js_control',
        title: 'Condicionais (if/else)',
        description: 'Tomando decisões no código',
        orderIndex: 0,
        xpReward: 50,
        type: LessonType.theory,
        exercises: [
          Exercise(
            id: 'ex_js_if_1',
            lessonId: 'les_js_if_else',
            question: 'Qual é a sintaxe correta para um bloco `else if` em JavaScript?',
            type: ExerciseType.multipleChoice,
            options: ['else if (condição)', 'elseif (condição)', 'else: if (condição)', 'else { if (condição) }'],
            correctAnswer: 'else if (condição)',
            explanation: 'A sintaxe correta para encadear múltiplas condições é `else if (condição)`.',
          ),
        ],
      ),
      Lesson(
        id: 'les_js_for_loop',
        moduleId: 'mod_js_control',
        title: 'Loop For',
        description: 'Repetição com contador',
        orderIndex: 1,
        xpReward: 50,
        type: LessonType.practice,
        exercises: [
          Exercise(
            id: 'ex_js_for_1',
            lessonId: 'les_js_for_loop',
            question: 'Quantas vezes o código dentro do loop será executado? `for (let i = 0; i < 3; i++) { console.log(i); }`',
            type: ExerciseType.multipleChoice,
            options: ['2', '3', '4', 'Infinitas'],
            correctAnswer: '3',
            explanation: 'O loop executa para i=0, i=1 e i=2. Quando i se torna 3, a condição `i < 3` é falsa e o loop para.',
          ),
        ],
      ),
      Lesson(
        id: 'les_js_while_loop',
        moduleId: 'mod_js_control',
        title: 'Loop While',
        description: 'Repetição baseada em condição',
        orderIndex: 2,
        xpReward: 50,
        type: LessonType.challenge,
        exercises: [
          Exercise(
            id: 'ex_js_while_1',
            lessonId: 'les_js_while_loop',
            question: 'Qual palavra-chave é usada para sair imediatamente de um loop (for ou while)?',
            type: ExerciseType.multipleChoice,
            options: ['continue', 'exit', 'break', 'stop'],
            correctAnswer: 'break',
            explanation: 'A palavra-chave `break` encerra o loop mais interno imediatamente.',
          ),
        ],
      ),
    ];
  }

  static List<Achievement> getAchievements() {
    return [];
  }
}
