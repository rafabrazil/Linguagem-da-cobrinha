import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/module.dart';
import '../models/lesson.dart';
import '../models/achievement.dart';
import '../models/user_progress.dart';
import '../data/python_course_data_rebuilt.dart';
import '../data/javascript_course_data_rebuilt.dart';
import '../data/logic_course_data_rebuilt.dart';

enum AvailableCourse { python, javascript, logic }

class AppProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  AvailableCourse _activeCourse = AvailableCourse.python;
  bool _godModeEnabled = false;

  List<Module> _modules = [];
  List<Lesson> _lessons = [];
  List<Achievement> _achievements = [];
  UserProgress? _userProgress;

  bool _initialized = false;

  ThemeMode get themeMode => _themeMode;
  AvailableCourse get activeCourse => _activeCourse;
  bool get godModeEnabled => _godModeEnabled;
  List<Module> get modules => _modules;
  List<Lesson> get lessons => _lessons;
  List<Achievement> get achievements => _achievements;
  UserProgress? get userProgress => _userProgress;
  bool get initialized => _initialized;
  bool get isLoggedIn => true; // Sempre logado no modo offline

  Future<void> initialize() async {
    if (_initialized) return;

    final prefs = await SharedPreferences.getInstance();
    _themeMode = ThemeMode.values[prefs.getInt('themeMode') ?? ThemeMode.system.index];
    _godModeEnabled = prefs.getBool('godMode') ?? false;
    _activeCourse = AvailableCourse.values[prefs.getInt('activeCourse') ?? AvailableCourse.python.index];

    await _loadCourseData();
    await _loadUserProgress();

    _initialized = true;
    notifyListeners();
  }

  Future<void> reloadData() async {
    await _loadCourseData();
  }

  Future<void> deleteModule(String moduleId) async {
    final prefs = await SharedPreferences.getInstance();
    final modulesString = prefs.getStringList('custom_modules') ?? [];
    modulesString.removeWhere((s) => Module.fromJson(jsonDecode(s)).id == moduleId);
    await prefs.setStringList('custom_modules', modulesString);
    await reloadData();
  }

  Future<void> deleteLesson(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    final lessonsString = prefs.getStringList('custom_lessons') ?? [];
    lessonsString.removeWhere((s) => Lesson.fromJson(jsonDecode(s)).id == lessonId);
    await prefs.setStringList('custom_lessons', lessonsString);
    await reloadData();
  }

  Future<void> _loadUserProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final progressString = prefs.getString('userProgress');
    if (progressString != null) {
      _userProgress = UserProgress.fromJson(jsonDecode(progressString));
    } else {
      _userProgress = UserProgress(userId: 'local_user');
      if (_modules.isNotEmpty) {
        _userProgress!.unlockModule(_modules.first.id);
      }
    }
  }

  Future<void> _saveProgress() async {
    if (_userProgress == null) return;
    final prefs = await SharedPreferences.getInstance();
    final progressString = jsonEncode(_userProgress!.toJson());
    await prefs.setString('userProgress', progressString);
  }

  Future<void> _loadCourseData() async {
    switch (_activeCourse) {
      case AvailableCourse.python:
        _modules = PythonCourseDataRebuilt.getModules();
        _lessons = PythonCourseDataRebuilt.getLessons();
        _achievements = PythonCourseDataRebuilt.getAchievements();
        break;
      case AvailableCourse.javascript:
        _modules = JavaScriptCourseDataRebuilt.getModules();
        _lessons = JavaScriptCourseDataRebuilt.getLessons();
        _achievements = JavaScriptCourseDataRebuilt.getAchievements();
        break;
      case AvailableCourse.logic:
        _modules = LogicCourseDataRebuilt.getModules();
        _lessons = LogicCourseDataRebuilt.getLessons();
        _achievements = LogicCourseDataRebuilt.getAchievements();
        break;
    }

    final prefs = await SharedPreferences.getInstance();
    
    // Load custom modules for the active course
    final customModulesString = prefs.getStringList('custom_modules') ?? [];
    final customModules = customModulesString
        .map((s) => Module.fromJson(jsonDecode(s)))
        .where((m) => m.course == _activeCourse)
        .toList();
    _modules.addAll(customModules);

    // Load custom lessons for the active course
    // This is a simplified approach. A better way would be to associate lessons with modules directly.
    final customLessonsString = prefs.getStringList('custom_lessons') ?? [];
    final customLessons = customLessonsString
        .map((s) => Lesson.fromJson(jsonDecode(s)))
        .toList();
    _lessons.addAll(customLessons);

    // Load custom exercises for the active course
    final customExercisesString = prefs.getStringList('custom_exercises') ?? [];
    final customExercises = customExercisesString
        .map((s) => Exercise.fromJson(jsonDecode(s)))
        .toList();

    for (var exercise in customExercises) {
      try {
        final lesson = _lessons.firstWhere((l) => l.id == exercise.lessonId);
        // A check could be added here to ensure the lesson belongs to the active course
        lesson.exercises.add(exercise);
      } catch (e) {
        print('Lesson not found for exercise: ${exercise.id}');
      }
    }
    
    notifyListeners();
  }


  Future<void> changeCourse(AvailableCourse newCourse) async {
    if (newCourse == _activeCourse) return;

    _activeCourse = newCourse;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('activeCourse', _activeCourse.index);
    
    await _loadCourseData();

    notifyListeners();
  }

  Future<void> _saveTheme() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('themeMode', _themeMode.index);
  }

  Future<void> _saveGodMode() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('godMode', _godModeEnabled);
  }

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    _saveTheme();
    notifyListeners();
  }

  void toggleGodMode() {
    _godModeEnabled = !_godModeEnabled;
    _saveGodMode();
    notifyListeners();
  }

  List<Lesson> getLessonsForModule(String moduleId) {
    return _lessons.where((lesson) => lesson.moduleId == moduleId).toList()
      ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
  }

  Module? getModuleById(String moduleId) {
    try {
      return _modules.firstWhere((module) => module.id == moduleId);
    } catch (e) {
      return null;
    }
  }

  Lesson? getLessonById(String lessonId) {
    try {
      return _lessons.firstWhere((lesson) => lesson.id == lessonId);
    } catch (e) {
      return null;
    }
  }

  bool isModuleUnlocked(String moduleId) {
    if (_godModeEnabled) return true;
    if (_userProgress == null) return false;
    if (_modules.isNotEmpty && _modules.first.id == moduleId) {
      return true;
    }
    return _userProgress!.isModuleUnlocked(moduleId);
  }

  bool isLessonUnlocked(String lessonId) {
    if (_godModeEnabled) return true;
    if (_userProgress == null) return false;

    final lesson = getLessonById(lessonId);
    if (lesson == null) return false;

    if (!isModuleUnlocked(lesson.moduleId)) {
      return false;
    }

    final moduleLessons = getLessonsForModule(lesson.moduleId);
    if (moduleLessons.isNotEmpty && moduleLessons.first.id == lessonId) {
      return true;
    }

    final lessonIndex = moduleLessons.indexWhere((l) => l.id == lessonId);
    if (lessonIndex > 0) {
      final previousLesson = moduleLessons[lessonIndex - 1];
      return _userProgress!.isLessonCompleted(previousLesson.id);
    }

    return false;
  }

  Future<void> completeLesson(String lessonId, int score) async {
    if (_userProgress == null) return;

    final lesson = getLessonById(lessonId);
    if (lesson == null) return;

    final xpEarned = (lesson.xpReward * score / 100).round();

    _userProgress!.completeLesson(lessonId, xpEarned);

    final moduleLessons = getLessonsForModule(lesson.moduleId);
    final allCompleted = moduleLessons.every((l) => _userProgress!.isLessonCompleted(l.id));

    if (allCompleted) {
      final currentModule = getModuleById(lesson.moduleId);
      if (currentModule != null) {
        final nextModuleIndex = currentModule.orderIndex + 1;
        if (nextModuleIndex < _modules.length) {
          final nextModule = _modules.firstWhere((m) => m.orderIndex == nextModuleIndex);
          _userProgress!.unlockModule(nextModule.id);
        }
      }
    }

    _checkAchievements();

    await _saveProgress();
    notifyListeners();
  }

  void _checkAchievements() {
    if (_userProgress == null) return;

    for (var achievement in _achievements) {
      if (_userProgress!.achievements.contains(achievement.id)) continue;

      bool unlocked = false;

      switch (achievement.type) {
        case AchievementType.lessonsCompleted:
          unlocked = _userProgress!.completedLessons.length >= achievement.targetValue;
          break;
        case AchievementType.streakDays:
          unlocked = _userProgress!.currentStreak >= achievement.targetValue;
          break;
        case AchievementType.xpEarned:
          unlocked = _userProgress!.totalXp >= achievement.targetValue;
          break;
        case AchievementType.moduleCompleted:
          int completedModules = 0;
          for (var module in _modules) {
            final moduleLessons = getLessonsForModule(module.id);
            if (moduleLessons.every((l) => _userProgress!.isLessonCompleted(l.id))) {
              completedModules++;
            }
          }
          unlocked = completedModules >= achievement.targetValue;
          break;
        default:
          break;
      }

      if (unlocked) {
        _userProgress!.addAchievement(achievement.id);
      }
    }
  }

  int getModuleProgress(String moduleId) {
    if (_userProgress == null) return 0;

    final moduleLessons = getLessonsForModule(moduleId);
    if (moduleLessons.isEmpty) return 0;

    final completedCount = moduleLessons.where((l) => _userProgress!.isLessonCompleted(l.id)).length;
    return (completedCount * 100 / moduleLessons.length).round();
  }

  List<Achievement> getUnlockedAchievements() {
    if (_userProgress == null) return [];
    return _achievements.where((a) => _userProgress!.achievements.contains(a.id)).toList();
  }
}
