class RecentActivity {
  final bool isOn;
  final String block;
  final String time;
  final int confirms;
  const RecentActivity({
    required this.isOn,
    required this.block,
    required this.time,
    required this.confirms,
  });
}

class Reporter {
  final String name;
  final String block;
  final String area;
  final int reports;
  final int confirms;
  final int accuracy;
  final String since;
  final String badge;
  final String bio;
  final List<RecentActivity> recent;

  const Reporter({
    required this.name,
    required this.block,
    required this.area,
    required this.reports,
    required this.confirms,
    required this.accuracy,
    required this.since,
    required this.badge,
    required this.bio,
    required this.recent,
  });
}

const List<Reporter> kReporters = [
  Reporter(
    name: 'Sana K.',
    block: 'Block 7',
    area: 'Gulshan-e-Iqbal, Karachi',
    reports: 28,
    confirms: 142,
    accuracy: 96,
    since: 'Jan 2026',
    badge: 'Top Reporter',
    bio: 'Mohalle ki light ka haal sab se pehle batati hain.',
    recent: [
      RecentActivity(isOn: false, block: 'Block 7', time: '39 min pehle', confirms: 9),
      RecentActivity(isOn: true, block: 'Block 7', time: '1 din pehle', confirms: 15),
      RecentActivity(isOn: false, block: 'Block 7', time: '2 din pehle', confirms: 11),
    ],
  ),
  Reporter(
    name: 'Imran A.',
    block: 'Block 3',
    area: 'Gulshan-e-Iqbal, Karachi',
    reports: 21,
    confirms: 118,
    accuracy: 93,
    since: 'Feb 2026',
    badge: 'Bharosemand',
    bio: 'Raat ke outages ki report zyada karte hain.',
    recent: [
      RecentActivity(isOn: true, block: 'Block 3', time: '5 min pehle', confirms: 21),
      RecentActivity(isOn: false, block: 'Block 3', time: '6 ghante pehle', confirms: 17),
      RecentActivity(isOn: true, block: 'Block 3', time: '1 din pehle', confirms: 10),
    ],
  ),
  Reporter(
    name: 'Hira M.',
    block: 'Block 3',
    area: 'Gulshan-e-Iqbal, Karachi',
    reports: 17,
    confirms: 96,
    accuracy: 91,
    since: 'Mar 2026',
    badge: 'Bharosemand',
    bio: 'Hamesha waqt ke sath report bhejti hain.',
    recent: [
      RecentActivity(isOn: false, block: 'Block 3', time: '6 ghante pehle', confirms: 17),
      RecentActivity(isOn: true, block: 'Block 3', time: '2 din pehle', confirms: 8),
    ],
  ),
  Reporter(
    name: 'Usman T.',
    block: 'Block 10-A',
    area: 'Gulshan-e-Iqbal, Karachi',
    reports: 14,
    confirms: 77,
    accuracy: 89,
    since: 'Apr 2026',
    badge: 'Active',
    bio: 'Block 10 ke liye zimmedar reporter.',
    recent: [
      RecentActivity(isOn: true, block: 'Block 10-A', time: '1 din pehle', confirms: 14),
      RecentActivity(isOn: false, block: 'Block 10-A', time: '3 din pehle', confirms: 6),
    ],
  ),
  Reporter(
    name: 'Bilal R.',
    block: 'Block 13-D',
    area: 'Gulshan-e-Iqbal, Karachi',
    reports: 12,
    confirms: 64,
    accuracy: 88,
    since: 'Apr 2026',
    badge: 'Active',
    bio: 'Block 13 ki taaza khabrein deta hai.',
    recent: [
      RecentActivity(isOn: false, block: 'Block 13-D', time: '42 min pehle', confirms: 12),
      RecentActivity(isOn: true, block: 'Block 13-D', time: '2 din pehle', confirms: 7),
    ],
  ),
  Reporter(
    name: 'Zara N.',
    block: 'Block 13-D',
    area: 'Gulshan-e-Iqbal, Karachi',
    reports: 8,
    confirms: 41,
    accuracy: 85,
    since: 'May 2026',
    badge: 'Naya',
    bio: 'Haal hi mein shamil hui hain.',
    recent: [
      RecentActivity(isOn: false, block: 'Block 13-D', time: '1 din pehle', confirms: 8),
    ],
  ),
];