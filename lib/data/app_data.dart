class OutageReport {
  final bool isOn;
  final String block;
  final String reporter;
  final int minutes;
  final int confirms;

  const OutageReport({
    required this.isOn,
    required this.block,
    required this.reporter,
    required this.minutes,
    required this.confirms,
  });

  String get timeLabel {
    if (minutes < 1) return 'Abhi';
    if (minutes < 60) return '$minutes min';
    if (minutes < 1440) return '${minutes ~/ 60} ghante';
    return '${minutes ~/ 1440} din';
  }
}

const Map<String, Map<String, List<String>>> kLocations = {
  'Sindh': {
    'Karachi': ['Gulshan-e-Iqbal', 'Korangi', 'North Nazimabad', 'Clifton', 'Malir'],
    'Hyderabad': ['Latifabad', 'Qasimabad', 'Hirabad', 'Cantt'],
  },
  'Punjab': {
    'Lahore': ['Gulberg', 'DHA', 'Johar Town', 'Model Town'],
    'Faisalabad': ['Madina Town', 'Samanabad', 'Peoples Colony'],
  },
  'KP': {
    'Peshawar': ['Hayatabad', 'University Town', 'Saddar'],
  },
  'Balochistan': {
    'Quetta': ['Satellite Town', 'Jinnah Town', 'Samungli Road'],
  },
};