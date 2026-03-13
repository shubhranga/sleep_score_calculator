class SleepCalculator {
  SleepCalculator({
    required this.sleepHours,
    required this.wakeUps,
    required this.bedtimeHour,
  });

  final double sleepHours;
  final int wakeUps;
  final int bedtimeHour;

  int? _sleepScore;

  int calculateSleepScore() {
    int durationScore;
    int interruptionScore;
    int timingScore;

    // Sleep duration score
    if (sleepHours >= 7 && sleepHours <= 9) {
      durationScore = 50;
    } else if (sleepHours >= 6) {
      durationScore = 40;
    } else if (sleepHours >= 5) {
      durationScore = 30;
    } else if (sleepHours >= 4) {
      durationScore = 20;
    } else {
      durationScore = 10;
    }

    // Wake-ups score
    if (wakeUps == 0) {
      interruptionScore = 30;
    } else if (wakeUps == 1) {
      interruptionScore = 25;
    } else if (wakeUps == 2) {
      interruptionScore = 20;
    } else if (wakeUps == 3) {
      interruptionScore = 10;
    } else {
      interruptionScore = 5;
    }

    // Bedtime score
    if (bedtimeHour == 22 || bedtimeHour == 23) {
      timingScore = 20;
    } else if (bedtimeHour == 0) {
      timingScore = 15;
    } else if (bedtimeHour == 1) {
      timingScore = 10;
    } else {
      timingScore = 5;
    }

    _sleepScore = durationScore + interruptionScore + timingScore;
    return _sleepScore!;
  }

  String getResult() {
    if (_sleepScore == null) {
      calculateSleepScore();
    }

    if (_sleepScore! >= 90) {
      return 'Excellent Sleep';
    } else if (_sleepScore! >= 75) {
      return 'Good Sleep';
    } else if (_sleepScore! >= 50) {
      return 'Average Sleep';
    } else {
      return 'Poor Sleep';
    }
  }

  String getInterpretation() {
    if (_sleepScore == null) {
      calculateSleepScore();
    }

    if (_sleepScore! >= 90) {
      return 'You had excellent sleep quality. Keep maintaining this routine.';
    } else if (_sleepScore! >= 75) {
      return 'Your sleep quality is good, but there is still room for improvement.';
    } else if (_sleepScore! >= 50) {
      return 'Your sleep is average. Try improving sleep timing and reducing interruptions.';
    } else {
      return 'Your sleep quality is poor. Try sleeping earlier and avoiding disturbances.';
    }
  }
}