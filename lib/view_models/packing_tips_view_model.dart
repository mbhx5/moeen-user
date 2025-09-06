import 'package:stacked/stacked.dart';

class PackingTip {
  final String imagePath;
  final String title;
  final List<String> tips;

  PackingTip({
    required this.imagePath,
    required this.title,
    required this.tips,
  });
}

class PackingTipsViewModel extends BaseViewModel {
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  final List<PackingTip> _tipsList = [
    PackingTip(
      imagePath: 'assets/images/furniture.png',
      title: 'Furniture / Boxes',
      tips: [
        'Dismantle large furniture when possible',
        'Wrap fragile items in bubble wrap or blankets',
        'Use tape to secure drawers and doors',
        'Stack boxes with heavy ones at the bottom',
      ],
    ),
    PackingTip(
      imagePath: 'assets/images/construction.png',
      title: 'Construction Material',
      tips: [
        'Use strong, sealed bags for loose debris (sand, gravel)',
        'Stack tiles or bricks neatly and securely',
        'Avoid sharp protruding edges',
        'Label hazardous materials clearly',
      ],
    ),
    PackingTip(
      imagePath: 'assets/images/appliances.png',
      title: 'Household Appliances',
      tips: [
        'Unplug and drain water (fridge, washer) 24h before pickup',
        'Tape doors shut and remove loose parts',
        'Avoid placing electronics directly on ground',
      ],
    ),
  ];

  List<PackingTip> get tipsList => _tipsList;

  void nextTip() {
    if (_currentIndex < _tipsList.length - 1) {
      _currentIndex++;
      notifyListeners();
    }
  }
}
