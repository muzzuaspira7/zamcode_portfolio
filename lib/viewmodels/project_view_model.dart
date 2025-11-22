import 'package:flutter/material.dart';

import '../models/project_model.dart';

class ProjectViewModel with ChangeNotifier{
  //  projects...
  final List<ProjectModel> projectList = [
  ProjectModel(
    id: 1,
    title: "Tarteel Academy",
    image: "https://picsum.photos/600/400?1",
    subtitle: "Online Quran Learning Platform",
    techUsed: ["Flutter", "Firebase", "Provider", "REST API"],
    playstore: "https://play.google.com/store/apps/details?id=tarteel",
    description:
        "A modern Quran learning app with live classes, progress tracking, chat, and attendance features.",
  ),

  ProjectModel(
    id: 2,
    title: "Quran App",
    image: "https://picsum.photos/600/400?2",
    subtitle: "Digital Quran with Tafsir & Audio",
    techUsed: ["Flutter", "Hive", "API Integration"],
    playstore: "https://play.google.com/store/apps/details?id=quran",
    description:
        "A beautifully designed Quran app with bookmarks, recitation audio, translations, and smooth UI.",
  ),

  ProjectModel(
    id: 3,
    title: "Initiation App",
    image: "https://picsum.photos/600/400?3",
    subtitle: "Onboarding & Training Platform",
    techUsed: ["Flutter", "Node.js", "MySQL", "Bloc"],
    playstore: "",
    description:
        "A training app for new employees featuring onboarding steps, progress tracking, and course modules.",
  ),
];
  int _currentCount = 0;

  int get currentCount => _currentCount;

  void updateCurrentCount(int index) {
    _currentCount = index;
    notifyListeners();
  }

}