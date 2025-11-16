/// Model for a Python lesson
class Lesson {
  final String id;
  final String moduleId;
  final String title;
  final String description;
  final int orderIndex;
  final int xpReward;
  final List<Exercise> exercises;
  final LessonType type;
  
  Lesson({
    required this.id,
    required this.moduleId,
    required this.title,
    required this.description,
    required this.orderIndex,
    required this.xpReward,
    required this.exercises,
    required this.type,
  });
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'moduleId': moduleId,
    'title': title,
    'description': description,
    'orderIndex': orderIndex,
    'xpReward': xpReward,
    'exercises': exercises.map((e) => e.toJson()).toList(),
    'type': type.toString(),
  };
  
  factory Lesson.fromJson(Map<String, dynamic> json) => Lesson(
    id: json['id'],
    moduleId: json['moduleId'],
    title: json['title'],
    description: json['description'],
    orderIndex: json['orderIndex'],
    xpReward: json['xpReward'],
    exercises: (json['exercises'] as List).map((e) => Exercise.fromJson(e)).toList(),
    type: LessonType.values.firstWhere((t) => t.toString() == json['type']),
  );
}

enum LessonType {
  theory,
  practice,
  challenge,
  review,
  logicQuiz, // Added new type for the special logic quiz
}

/// Model for an exercise within a lesson
class Exercise {
  final String id;
  final String lessonId;
  final String question;
  final ExerciseType type;
  final List<String>? options;
  final String correctAnswer;
  final String? codeTemplate;
  final String? hint;
  final String explanation;
  
  Exercise({
    required this.id,
    required this.lessonId,
    required this.question,
    required this.type,
    this.options, // No longer required
    required this.correctAnswer,
    this.codeTemplate,
    this.hint,
    required this.explanation,
  });
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'lessonId': lessonId,
    'question': question,
    'type': type.toString(),
    'options': options,
    'correctAnswer': correctAnswer,
    'codeTemplate': codeTemplate,
    'hint': hint,
    'explanation': explanation,
  };
  
  factory Exercise.fromJson(Map<String, dynamic> json) => Exercise(
    id: json['id'],
    lessonId: json['lessonId'],
    question: json['question'],
    type: ExerciseType.values.firstWhere((t) => t.toString() == json['type']),
    options: json['options'] != null ? List<String>.from(json['options']) : null,
    correctAnswer: json['correctAnswer'],
    codeTemplate: json['codeTemplate'],
    hint: json['hint'],
    explanation: json['explanation'],
  );
}

enum ExerciseType {
  multipleChoice,
  fillInCode,
  dragAndDrop,
  trueOrFalse,
  codeOutput,
  interactiveVenn, // Added new type
}
