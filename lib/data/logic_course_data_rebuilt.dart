import 'package:pylearn/models/achievement.dart';
import 'package:pylearn/providers/app_provider.dart';

import '../models/module.dart';
import '../models/lesson.dart';

class LogicCourseDataRebuilt {
  static List<Module> getModules() {
    return [
      Module(
        id: 'mod_logic_fundamentos',
        title: 'Fundamentos da Lógica Proposicional',
        description: 'Conceitos básicos, negação, conjunção, disjunção e tabelas verdade.',
        icon: '⚖️',
        orderIndex: 0,
        difficulty: ModuleDifficulty.intermediate,
        lessonIds: [
          'les_logic_negation',
          'les_logic_truth_table',
          'les_logic_conjunction',
          'les_logic_disjunction',
          'les_logic_conditional',
          'les_logic_biconditional',
          'les_logic_tautology',
          'les_logic_contradiction',
          'les_logic_contingency',
        ],
        totalXp: 450,
        course: AvailableCourse.logic,
      ),
      Module(
        id: 'mod_logic_inferencia',
        title: 'Regras de Inferência',
        description: 'Aprenda a construir argumentos válidos com Modus Ponens, Modus Tollens e Silogismos.',
        icon: '➡️',
        orderIndex: 1,
        difficulty: ModuleDifficulty.intermediate,
        lessonIds: [
          'les_logic_modus_ponens',
          'les_logic_modus_tollens',
          'les_logic_silogismo_disjuntivo',
          'les_logic_silogismo_hipotetico',
        ],
        totalXp: 200,
        course: AvailableCourse.logic,
      ),
    ];
  }

  static List<Lesson> getLessons() {
    return [
      // ===================================
      // MÓDULO 1: Fundamentos da Lógica
      // ===================================
      Lesson(
        id: 'les_logic_negation', moduleId: 'mod_logic_fundamentos', title: 'Negação de Proposições', description: 'Aprenda a negar proposições simples e compostas.', orderIndex: 0, xpReward: 50, type: LessonType.logicQuiz,
        exercises: [
          Exercise(id: 'ex_negation_1', lessonId: 'les_logic_negation', question: 'Qual é a negação correta de "Todos os cachorros são amigáveis"?', type: ExerciseType.multipleChoice, options: ['Nenhum cachorro é amigável.', 'Todos os cachorros não são amigáveis.', 'Algum cachorro não é amigável.', 'Algum cachorro é amigável.'], correctAnswer: 'Algum cachorro não é amigável.', explanation: 'Para negar "Todo A é B", basta encontrar um A que não é B. Portanto, a negação é "Algum A não é B".'),
          Exercise(id: 'ex_negation_2', lessonId: 'les_logic_negation', question: 'Qual é a negação da proposição "O céu é azul E a grama é verde"?', type: ExerciseType.multipleChoice, options: ['O céu não é azul E a grama não é verde.', 'O céu não é azul OU a grama não é verde.', 'O céu é azul OU a grama é verde.', 'Se o céu não é azul, então a grama não é verde.'], correctAnswer: 'O céu não é azul OU a grama não é verde.', explanation: 'Pela Lei de De Morgan, a negação de uma conjunção (P ∧ Q) é a disjunção das negações (¬P ∨ ¬Q).'),
          Exercise(id: 'ex_negation_3', lessonId: 'les_logic_negation', question: 'A negação de "Se chove, então eu levo o guarda-chuva" é:', type: ExerciseType.multipleChoice, options: ['Se não chove, então eu não levo o guarda-chuva.', 'Chove E eu não levo o guarda-chuva.', 'Não chove OU eu levo o guarda-chuva.', 'Eu levo o guarda-chuva E não chove.'], correctAnswer: 'Chove E eu não levo o guarda-chuva.', explanation: 'A negação de uma condicional (P → Q) é a conjunção do antecedente com a negação do consequente (P ∧ ¬Q).'),
        ],
      ),
      Lesson(
        id: 'les_logic_truth_table', moduleId: 'mod_logic_fundamentos', title: 'Tabela Verdade', description: 'Entenda proposições compostas.', orderIndex: 1, xpReward: 50, type: LessonType.logicQuiz,
        exercises: [
          Exercise(id: 'ex_truth_table_1', lessonId: 'les_logic_truth_table', question: 'Qual é o valor de verdade da proposição "P ∧ ¬P"?', type: ExerciseType.multipleChoice, options: ['Verdadeiro', 'Falso', 'Depende de P'], correctAnswer: 'Falso', explanation: 'A conjunção de uma proposição com sua negação é sempre falsa (uma contradição).'),
          Exercise(id: 'ex_truth_table_2', lessonId: 'les_logic_truth_table', question: 'Quantas linhas tem a tabela verdade para uma proposição composta com 3 variáveis (P, Q, R)?', type: ExerciseType.multipleChoice, options: ['4', '6', '8', '16'], correctAnswer: '8', explanation: 'O número de linhas é dado por 2^n, onde n é o número de variáveis. 2³ = 8.'),
          Exercise(id: 'ex_truth_table_3', lessonId: 'les_logic_truth_table', question: 'Se P é Verdadeiro e Q é Falso, qual é o valor de verdade de P ∨ Q?', type: ExerciseType.multipleChoice, options: ['Verdadeiro', 'Falso'], correctAnswer: 'Verdadeiro', explanation: 'A disjunção (OU) é verdadeira se pelo menos uma das proposições for verdadeira.'),
        ],
      ),
      Lesson(
        id: 'les_logic_conjunction', moduleId: 'mod_logic_fundamentos', title: 'Conjunção (E)', description: 'Aprenda a conectar proposições com o operador E (∧).', orderIndex: 2, xpReward: 50, type: LessonType.logicQuiz,
        exercises: [
          Exercise(id: 'ex_conjunction_1', lessonId: 'les_logic_conjunction', question: 'Em qual caso a conjunção (P ∧ Q) é Verdadeira?', type: ExerciseType.multipleChoice, options: ['P é Verdadeiro e Q é Falso', 'P é Falso e Q é Verdadeiro', 'Ambas são Verdadeiras', 'Ambas são Falsas'], correctAnswer: 'Ambas são Verdadeiras', explanation: 'A conjunção só é verdadeira se todas as proposições conectadas forem verdadeiras.'),
        ],
      ),
      Lesson(
        id: 'les_logic_disjunction', moduleId: 'mod_logic_fundamentos', title: 'Disjunção (OU)', description: 'Aprenda a conectar proposições com o operador OU (∨).', orderIndex: 3, xpReward: 50, type: LessonType.logicQuiz,
        exercises: [
          Exercise(id: 'ex_disjunction_1', lessonId: 'les_logic_disjunction', question: 'Qual é o valor de verdade de uma disjunção (P ∨ Q) se P é Falso e Q é Verdadeiro?', type: ExerciseType.multipleChoice, options: ['Verdadeiro', 'Depende', 'Falso'], correctAnswer: 'Verdadeiro', explanation: 'Uma disjunção é verdadeira se pelo menos uma das proposições for verdadeira.'),
        ],
      ),
      Lesson(
        id: 'les_logic_conditional', moduleId: 'mod_logic_fundamentos', title: 'A Condicional (Se... Então)', description: 'Entenda a implicação lógica (→).', orderIndex: 4, xpReward: 50, type: LessonType.logicQuiz,
        exercises: [
          Exercise(id: 'ex_conditional_1', lessonId: 'les_logic_conditional', question: 'Em qual caso a proposição condicional (P → Q) é Falsa?', type: ExerciseType.multipleChoice, options: ['P é Falso e Q é Verdadeiro', 'P é Verdadeiro e Q é Falso', 'Ambas são Verdadeiras', 'Ambas são Falsas'], correctAnswer: 'P é Verdadeiro e Q é Falso', explanation: 'A condicional só é falsa quando o antecedente (P) é verdadeiro e o consequente (Q) é falso.'),
        ],
      ),
      Lesson(
        id: 'les_logic_biconditional', moduleId: 'mod_logic_fundamentos', title: 'A Bicondicional (Se e Somente Se)', description: 'Entenda a equivalência lógica (↔).', orderIndex: 5, xpReward: 50, type: LessonType.logicQuiz,
        exercises: [
          Exercise(id: 'ex_biconditional_1', lessonId: 'les_logic_biconditional', question: 'Quando a proposição bicondicional (P ↔ Q) é Verdadeira?', type: ExerciseType.multipleChoice, options: ['Quando P é Falso e Q é Verdadeiro', 'Quando P e Q têm o mesmo valor de verdade', 'Quando P é Verdadeiro e Q é Falso'], correctAnswer: 'Quando P e Q têm o mesmo valor de verdade', explanation: 'A bicondicional é verdadeira quando as duas proposições são logicamente equivalentes, ou seja, têm o mesmo valor de verdade.'),
        ],
      ),
      Lesson(
        id: 'les_logic_tautology', moduleId: 'mod_logic_fundamentos', title: 'Tautologia', description: 'Proposições que são sempre verdadeiras.', orderIndex: 6, xpReward: 50, type: LessonType.logicQuiz,
        exercises: [
          Exercise(id: 'ex_tautology_1', lessonId: 'les_logic_tautology', question: 'Qual das seguintes é uma Tautologia?', type: ExerciseType.multipleChoice, options: ['P ∧ ¬P','P → P','P ∧ Q'], correctAnswer: 'P → P', explanation: 'O princípio da identidade (P implica P) é sempre verdadeiro.'),
        ],
      ),
      Lesson(
        id: 'les_logic_contradiction', moduleId: 'mod_logic_fundamentos', title: 'Contradição', description: 'Proposições que são sempre falsas.', orderIndex: 7, xpReward: 50, type: LessonType.logicQuiz,
        exercises: [
          Exercise(id: 'ex_contradiction_1', lessonId: 'les_logic_contradiction', question: 'Qual das seguintes é uma Contradição?', type: ExerciseType.multipleChoice, options: ['P ∧ ¬P','P → P','P ∨ ¬P'], correctAnswer: 'P ∧ ¬P', explanation: 'O princípio da não-contradição (P e não P) é sempre falso.'),
        ],
      ),
      Lesson(
        id: 'les_logic_contingency', moduleId: 'mod_logic_fundamentos', title: 'Contingência', description: 'Proposições que podem ser verdadeiras ou falsas.', orderIndex: 8, xpReward: 50, type: LessonType.logicQuiz,
        exercises: [
          Exercise(id: 'ex_contingency_1', lessonId: 'les_logic_contingency', question: 'Uma proposição contingente é aquela que...', type: ExerciseType.multipleChoice, options: ['É sempre verdadeira','Pode ser verdadeira ou falsa dependendo do valor de suas variáveis','É sempre falsa'], correctAnswer: 'Pode ser verdadeira ou falsa dependendo do valor de suas variáveis', explanation: 'O valor de verdade de uma contingência depende da atribuição de valores às suas variáveis.'),
        ],
      ),
      // ===================================
      // MÓDULO 2: Regras de Inferência
      // ===================================
      Lesson(
        id: 'les_logic_modus_ponens', moduleId: 'mod_logic_inferencia', title: 'Modus Ponens', description: 'Regra de inferência: Se P → Q e P, então Q.', orderIndex: 0, xpReward: 50, type: LessonType.logicQuiz,
        exercises: [
          Exercise(id: 'ex_mp_1', lessonId: 'les_logic_modus_ponens', question: 'Dadas as premissas: 1) Se está chovendo, então a rua está molhada. 2) Está chovendo. Qual é a conclusão válida pelo Modus Ponens?', type: ExerciseType.multipleChoice, options: ['A rua não está molhada.', 'Não está chovendo.', 'A rua está molhada.', 'A rua pode ou não estar molhada.'], correctAnswer: 'A rua está molhada.', explanation: 'Modus Ponens (Afirmação do Antecedente): Se P implica Q, e P é verdadeiro, então Q deve ser verdadeiro.'),
        ],
      ),
      Lesson(
        id: 'les_logic_modus_tollens', moduleId: 'mod_logic_inferencia', title: 'Modus Tollens', description: 'Regra de inferência: Se P → Q e ¬Q, então ¬P.', orderIndex: 1, xpReward: 50, type: LessonType.logicQuiz,
        exercises: [
          Exercise(id: 'ex_mt_1', lessonId: 'les_logic_modus_tollens', question: 'Dadas as premissas: 1) Se está chovendo, então a rua está molhada. 2) A rua NÃO está molhada. Qual é a conclusão válida pelo Modus Tollens?', type: ExerciseType.multipleChoice, options: ['Está chovendo.', 'Não está chovendo.', 'A rua está molhada.', 'A rua pode ou não estar molhada.'], correctAnswer: 'Não está chovendo.', explanation: 'Modus Tollens (Negação do Consequente): Se P implica Q, e Q é falso, então P deve ser falso.'),
        ],
      ),
      Lesson(
        id: 'les_logic_silogismo_disjuntivo', moduleId: 'mod_logic_inferencia', title: 'Silogismo Disjuntivo', description: 'Regra de inferência: Se P ∨ Q e ¬P, então Q.', orderIndex: 2, xpReward: 50, type: LessonType.logicQuiz,
        exercises: [
          Exercise(id: 'ex_sd_1', lessonId: 'les_logic_silogismo_disjuntivo', question: 'Dadas as premissas: 1) O carro é vermelho OU o carro é azul. 2) O carro NÃO é vermelho. Qual é a conclusão válida?', type: ExerciseType.multipleChoice, options: ['O carro é vermelho.', 'O carro é azul.', 'O carro não é azul.', 'O carro não tem cor.'], correctAnswer: 'O carro é azul.', explanation: 'Silogismo Disjuntivo: Se temos uma disjunção e negamos uma das partes, a outra parte deve ser verdadeira.'),
        ],
      ),
      Lesson(
        id: 'les_logic_silogismo_hipotetico', moduleId: 'mod_logic_inferencia', title: 'Silogismo Hipotético', description: 'Regra de inferência: Se P → Q e Q → R, então P → R.', orderIndex: 3, xpReward: 50, type: LessonType.logicQuiz,
        exercises: [
          Exercise(id: 'ex_sh_1', lessonId: 'les_logic_silogismo_hipotetico', question: 'Dadas as premissas: 1) Se estudo, então passo. 2) Se passo, então viajo. Qual é a conclusão válida?', type: ExerciseType.multipleChoice, options: ['Se viajo, então estudo.', 'Se não estudo, então não viajo.', 'Se estudo, então viajo.', 'Eu viajo.'], correctAnswer: 'Se estudo, então viajo.', explanation: 'Silogismo Hipotético: Permite encadear condicionais. Se P implica Q, e Q implica R, então P implica R.'),
        ],
      ),
    ];
  }

  static List<Achievement> getAchievements() {
    return [];
  }
}
