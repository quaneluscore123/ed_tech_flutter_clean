import 'package:resources/resources.dart';

class QuizFormat {
  const QuizFormat._();

  static const _secondsPerMinute = 60;
  static const _firstLetterCode = 65;

  static String letter(int index) => String.fromCharCode(_firstLetterCode + index);

  static String clock(int seconds) =>
      '${_twoDigits(seconds ~/ _secondsPerMinute)}:${_twoDigits(seconds % _secondsPerMinute)}';

  static String dateAndTime(DateTime dateTime, {DateTime? now}) => S.current.dateAndTime(
        _date(dateTime, now ?? DateTime.now()),
        '${_twoDigits(dateTime.hour)}:${_twoDigits(dateTime.minute)}',
      );

  static String _date(DateTime dateTime, DateTime now) {
    final days = DateTime.utc(now.year, now.month, now.day)
        .difference(DateTime.utc(dateTime.year, dateTime.month, dateTime.day))
        .inDays;

    if (days == 0) {
      return S.current.today;
    }
    if (days == 1) {
      return S.current.yesterday;
    }
    if (days > 1 && days < DateTime.daysPerWeek) {
      return _weekday(dateTime.weekday);
    }

    return '${_twoDigits(dateTime.day)}/${_twoDigits(dateTime.month)}/${dateTime.year}';
  }

  static String _weekday(int weekday) {
    return switch (weekday) {
      DateTime.monday => S.current.monday,
      DateTime.tuesday => S.current.tuesday,
      DateTime.wednesday => S.current.wednesday,
      DateTime.thursday => S.current.thursday,
      DateTime.friday => S.current.friday,
      DateTime.saturday => S.current.saturday,
      _ => S.current.sunday,
    };
  }

  static String _twoDigits(int value) => value.toString().padLeft(2, '0');
}
