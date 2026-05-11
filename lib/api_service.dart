import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

class WorldCupData {
  final List<FootballMatch> matches;
  final List<FootballTeam> teams;
  WorldCupData(this.matches, this.teams);
}

class ApiService {
  Future<WorldCupData> fetchWorldCupData() async {
    final url = Uri.parse('https://fifa-2022-schedule-and-stats.p.rapidapi.com/schedule?date=2022-11-22&utc_offset=8');

    try {
      final response = await http.get(
        url,
        headers: {
          'X-RapidAPI-Key': 'c88b1b355dmsh3a7a91aff11ec7dp12fcafjsnd9f8372abe37',
          'X-RapidAPI-Host': 'fifa-2022-schedule-and-stats.p.rapidapi.com'
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        List<dynamic> matchesJson = data['matches'] ?? [];

        List<FootballMatch> matchesList = [];
        Map<String, FootballTeam> uniqueTeams = {};

        for (var json in matchesJson) {
          var match = FootballMatch.fromJson(json);
          matchesList.add(match);

          uniqueTeams[match.homeTeam.id] = match.homeTeam;
          uniqueTeams[match.awayTeam.id] = match.awayTeam;
        }

        return WorldCupData(matchesList, uniqueTeams.values.toList());
      } else {
        throw Exception('Lỗi máy chủ: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Lỗi mạng hoặc API: $e');
    }
  }
}