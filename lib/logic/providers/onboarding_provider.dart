import 'dart:async';
import 'package:flutter/material.dart';
import 'package:weel_booking/l10n/app_localizations.dart';


class OnboardingProvider extends ChangeNotifier {
  
  List<OnboardingData> _onboardingItems = [];
  int _currentIndex = 0;
  Timer? _timer;
  bool _isInitialized = false;

  
  int get currentIndex => _currentIndex;
  bool get isInitialized => _isInitialized;

  
  OnboardingData get currentItem =>
      _onboardingItems.isNotEmpty ? _onboardingItems[_currentIndex] : _fallbackData;
  
  
  final OnboardingData _fallbackData = OnboardingData(title: '', location: '', imagePath: 'assets/images/onboarding/1.png');

  

  
  void initialize(AppLocalizations tr) {
    if (_isInitialized) return; 

    _onboardingItems = [
      OnboardingData(
        title: tr.onboardingSkiResortsTitle,
        location: tr.onboardingSkiResortsLocation,
        imagePath: 'assets/images/onboarding/1.png',
      ),
      OnboardingData(
        title: tr.onboardingBeachVacationTitle,
        location: tr.onboardingBeachVacationLocation,
        imagePath: 'assets/images/onboarding/2.png',
      ),
      OnboardingData(
        title: tr.onboardingCityToursTitle,
        location: tr.onboardingCityToursLocation,
        imagePath: 'assets/images/onboarding/3.png',
      ),
    ];
    _isInitialized = true;
    _startTimer();
    
    
   Future.microtask(notifyListeners);
  }

  
  void _startTimer() {
    _timer?.cancel(); 
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      _currentIndex = (_currentIndex + 1) % _onboardingItems.length;
      notifyListeners(); 
    });
  }

  
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

class OnboardingData {
  final String title;
  final String location;
  final String imagePath;

  OnboardingData({
    required this.title,
    required this.location,
    required this.imagePath,
  });
}
