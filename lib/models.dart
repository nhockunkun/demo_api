
class FootballTeam {
  final String id;
  final String name;
  final String countryCode;
  final String tactics;

  FootballTeam({
    required this.id,
    required this.name,
    required this.countryCode,
    required this.tactics,
  });

  factory FootballTeam.fromJson(Map<String, dynamic> json) {
    String teamName = 'Chưa rõ';
    if (json['TeamName'] != null && (json['TeamName'] as List).isNotEmpty) {
      teamName = json['TeamName'][0]['Description'] ?? 'Chưa rõ';
    }

    return FootballTeam(
      id: json['IdTeam']?.toString() ?? '',
      name: teamName,
      countryCode: json['IdCountry'] ?? '',
      tactics: json['Tactics'] ?? 'Chưa có thông tin',
    );
  }
}

class FootballMatch {
  final FootballTeam homeTeam;
  final FootballTeam awayTeam;
  final String homeScore;
  final String awayScore;
  final String stadiumName;
  final String matchTime;

  FootballMatch({
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.stadiumName,
    required this.matchTime,
  });

  factory FootballMatch.fromJson(Map<String, dynamic> json) {
    String stadium = 'Chưa rõ sân';
    if (json['Stadium'] != null &&
        json['Stadium']['Name'] != null &&
        (json['Stadium']['Name'] as List).isNotEmpty) {
      stadium = json['Stadium']['Name'][0]['Description'] ?? 'Chưa rõ sân';
    }

    String formattedTime = 'Chưa rõ thời gian';
    if (json['LocalDate'] != null) {
      DateTime dt = DateTime.parse(json['LocalDate']);
      formattedTime = '${dt.day}/${dt.month} - ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    }

    return FootballMatch(
      homeTeam: FootballTeam.fromJson(json['Home'] ?? {}),
      awayTeam: FootballTeam.fromJson(json['Away'] ?? {}),
      homeScore: json['Home']?['Score']?.toString() ?? '0',
      awayScore: json['Away']?['Score']?.toString() ?? '0',
      stadiumName: stadium,
      matchTime: formattedTime,
    );
  }
}