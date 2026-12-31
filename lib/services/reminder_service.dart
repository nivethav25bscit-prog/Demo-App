import 'package:material_ui/material_ui.dart';

/// Manages optional daily scam-awareness reminders and user notification consent.
class ReminderService extends ChangeNotifier {
  ReminderService._();

  static final ReminderService instance = ReminderService._();

  bool _permissionGranted = false;
  bool _dailyRemindersEnabled = false;
  TimeOfDay _reminderTime = const TimeOfDay(hour: 9, minute: 0);

  bool get permissionGranted => _permissionGranted;
  bool get dailyRemindersEnabled => _dailyRemindersEnabled;
  TimeOfDay get reminderTime => _reminderTime;

  String get formattedTime {
    final hour = _reminderTime.hourOfPeriod == 0 ? 12 : _reminderTime.hourOfPeriod;
    final minute = _reminderTime.minute.toString().padLeft(2, '0');
    final period = _reminderTime.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  /// Requests user permission and enables daily reminders if granted.
  bool enableWithPermission({required bool userGrantedPermission}) {
    _permissionGranted = userGrantedPermission;
    _dailyRemindersEnabled = userGrantedPermission;
    notifyListeners();
    return _dailyRemindersEnabled;
  }

  void disableReminders() {
    _dailyRemindersEnabled = false;
    notifyListeners();
  }

  void updateReminderTime(TimeOfDay time) {
    _reminderTime = time;
    notifyListeners();
  }

  @visibleForTesting
  void reset() {
    _permissionGranted = false;
    _dailyRemindersEnabled = false;
    _reminderTime = const TimeOfDay(hour: 9, minute: 0);
    notifyListeners();
  }
}
