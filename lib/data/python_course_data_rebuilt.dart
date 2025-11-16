import 'package:pylearn/providers/app_provider.dart';

import '../models/module.dart';
import '../models/lesson.dart';
import '../models/achievement.dart';

class PythonCourseDataRebuilt {
  static List<Module> getModules() {
    return [
      Module(
        id: 'mod_basics',
        title: 'Python Básico',
        description: 'Aprenda os fundamentos do Python',
        icon: '🐍',
        orderIndex: 0,
        difficulty: ModuleDifficulty.beginner,
        lessonIds: [
          'les_py_hello',
          'les_py_variables',
          'les_py_types',
          'les_py_operators'
        ],
        totalXp: 200,
        course: AvailableCourse.python,
      ),
      Module(
        id: 'mod_control',
        title: 'Estruturas de Controle',
        description: 'If, else, loops e condições',
        icon: '🔀',
        orderIndex: 1,
        difficulty: ModuleDifficulty.beginner,
        lessonIds: ['les_py_if', 'les_py_for', 'les_py_while'],
        totalXp: 150,
        course: AvailableCourse.python,
      ),
    ];
  }

  static List<Lesson> getLessons() {
    return [
      // Módulo 1: Python Básico
      Lesson(
        id: 'les_py_hello',
        moduleId: 'mod_basics',
        title: 'Olá, Python!',
        description: 'Seu primeiro programa em Python',
        orderIndex: 0,
        xpReward: 50,
        type: LessonType.theory,
        exercises: [
          Exercise(
            id: 'ex_py_hello_1',
            lessonId: 'les_py_hello',
            question: 'Qual função é usada para imprimir dados na saída padrão em Python?',
            type: ExerciseType.multipleChoice,
            options: ['echo()', 'print()', 'display()', 'output()'],
            correctAnswer: 'print()',
            explanation: 'A função `print()` é a função padrão para exibir texto no console em Python.',
          ),
          Exercise(
            id: 'ex_py_hello_2',
            lessonId: 'les_py_hello',
            question: 'Qual caractere é usado para iniciar um comentário de uma linha em Python?',
            type: ExerciseType.multipleChoice,
            options: ['//', '#', '/*', '--'],
            correctAnswer: '#',
            explanation: 'O caractere `#` é usado para comentários de uma única linha em Python.',
          ),
          Exercise(
            id: 'ex_py_hello_3',
            lessonId: 'les_py_hello',
            question: 'A indentação é opcional em Python, servindo apenas para legibilidade.',
            type: ExerciseType.trueOrFalse,
            options: ['Verdadeiro', 'Falso'],
            correctAnswer: 'Falso',
            explanation: 'A indentação é obrigatória em Python e é usada para definir blocos de código.',
          ),
        ],
      ),
      Lesson(
        id: 'les_py_variables',
        moduleId: 'mod_basics',
        title: 'Variáveis',
        description: 'Armazenando dados em variáveis',
        orderIndex: 1,
        xpReward: 50,
        type: LessonType.practice,
        exercises: [
          Exercise(
            id: 'ex_py_var_1',
            lessonId: 'les_py_variables',
            question: 'Como você atribui o valor 10 a uma variável chamada `idade` em Python?',
            type: ExerciseType.multipleChoice,
            options: ['int idade = 10', 'idade := 10', 'idade = 10', 'var idade = 10'],
            correctAnswer: 'idade = 10',
            explanation: 'Em Python, a atribuição é feita diretamente com o sinal de igual (`=`), sem a necessidade de declarar o tipo ou usar palavras-chave como `var`.',
          ),
          Exercise(
            id: 'ex_py_var_2',
            lessonId: 'les_py_variables',
            question: 'Qual é o resultado da expressão: `nome = "Python"; nome = 3; print(nome)`?',
            type: ExerciseType.multipleChoice,
            options: ['Python', '3', 'Erro de tipo', 'Erro de sintaxe'],
            correctAnswer: '3',
            explanation: 'Python é uma linguagem de tipagem dinâmica, permitindo que uma variável mude de tipo. O último valor atribuído é 3.',
          ),
        ],
      ),
      Lesson(
        id: 'les_py_types',
        moduleId: 'mod_basics',
        title: 'Tipos de Dados',
        description: 'Números, strings, booleanos e mais',
        orderIndex: 2,
        xpReward: 50,
        type: LessonType.theory,
        exercises: [
          Exercise(
            id: 'ex_py_types_1',
            lessonId: 'les_py_types',
            question: 'Qual função é usada para verificar o tipo de dado de uma variável em Python?',
            type: ExerciseType.multipleChoice,
            options: ['typeOf()', 'getType()', 'type()', 'dataType()'],
            correctAnswer: 'type()',
            explanation: 'A função embutida `type()` retorna o tipo de um objeto.',
          ),
          Exercise(
            id: 'ex_py_types_2',
            lessonId: 'les_py_types',
            question: 'Qual tipo de dado é usado para armazenar uma sequência ordenada e imutável de elementos?',
            type: ExerciseType.multipleChoice,
            options: ['list', 'tuple', 'dict', 'set'],
            correctAnswer: 'tuple',
            explanation: 'Tuplas (`tuple`) são coleções ordenadas e imutáveis, enquanto listas (`list`) são mutáveis.',
          ),
        ],
      ),
      Lesson(
        id: 'les_py_operators',
        moduleId: 'mod_basics',
        title: 'Operadores',
        description: 'Aritméticos e Lógicos',
        orderIndex: 3,
        xpReward: 50,
        type: LessonType.practice,
        exercises: [
          Exercise(
            id: 'ex_py_op_1',
            lessonId: 'les_py_operators',
            question: 'Qual operador realiza a divisão inteira (retorna apenas a parte inteira do resultado) em Python?',
            type: ExerciseType.multipleChoice,
            options: ['/', '%', '//', '**'],
            correctAnswer: '//',
            explanation: 'O operador `//` realiza a divisão de piso (floor division), retornando o maior inteiro menor ou igual ao quociente.',
          ),
          Exercise(
            id: 'ex_py_op_2',
            lessonId: 'les_py_operators',
            question: 'Qual é o resultado da expressão booleana: `(5 > 3) and (10 < 5)`?',
            type: ExerciseType.multipleChoice,
            options: ['True', 'False', '5', '10'],
            correctAnswer: 'False',
            explanation: '`(5 > 3)` é `True`. `(10 < 5)` é `False`. `True and False` resulta em `False`.',
          ),
        ],
      ),
      // Módulo 2: Estruturas de Controle
      Lesson(
        id: 'les_py_if',
        moduleId: 'mod_control',
        title: 'Condições If/Else',
        description: 'Tomando decisões no código',
        orderIndex: 0,
        xpReward: 50,
        type: LessonType.theory,
        exercises: [
          Exercise(
            id: 'ex_py_if_1',
            lessonId: 'les_py_if',
            question: 'Qual palavra-chave é usada para adicionar uma condição alternativa em uma estrutura `if` em Python?',
            type: ExerciseType.multipleChoice,
            options: ['else if', 'elif', 'otherwise', 'else_if'],
            correctAnswer: 'elif',
            explanation: 'A palavra-chave `elif` (abreviação de "else if") é usada para testar múltiplas condições.',
          ),
          Exercise(
            id: 'ex_py_if_2',
            lessonId: 'les_py_if',
            question: 'O que o código a seguir irá imprimir? `x = 10; if x > 5: print("A"); if x < 15: print("B")`',
            type: ExerciseType.multipleChoice,
            options: ['A', 'B', 'AB', 'Nada'],
            correctAnswer: 'AB',
            explanation: 'Ambas as condições `if` são avaliadas independentemente e ambas são verdadeiras, então "A" e "B" são impressos.',
          ),
        ],
      ),
      Lesson(
        id: 'les_py_for',
        moduleId: 'mod_control',
        title: 'Loop For',
        description: 'Repetição com iteráveis',
        orderIndex: 1,
        xpReward: 50,
        type: LessonType.practice,
        exercises: [
          Exercise(
            id: 'ex_py_for_1',
            lessonId: 'les_py_for',
            question: 'Qual função é comumente usada com o loop `for` para iterar sobre uma sequência de números?',
            type: ExerciseType.multipleChoice,
            options: ['sequence()', 'range()', 'iterate()', 'loop()'],
            correctAnswer: 'range()',
            explanation: 'A função `range()` gera uma sequência imutável de números, frequentemente usada para controlar loops `for`.',
          ),
        ],
      ),
      Lesson(
        id: 'les_py_while',
        moduleId: 'mod_control',
        title: 'Loop While',
        description: 'Repetição baseada em condição',
        orderIndex: 2,
        xpReward: 50,
        type: LessonType.challenge,
        exercises: [
          Exercise(
            id: 'ex_py_while_1',
            lessonId: 'les_py_while',
            question: 'Qual palavra-chave é usada para pular a iteração atual de um loop e ir para a próxima?',
            type: ExerciseType.multipleChoice,
            options: ['break', 'skip', 'continue', 'next'],
            correctAnswer: 'continue',
            explanation: 'A palavra-chave `continue` interrompe a iteração atual do loop e passa para a próxima iteração.',
          ),
        ],
      ),
    ];
  }

  static List<Achievement> getAchievements() {
    return [];
  }
}
