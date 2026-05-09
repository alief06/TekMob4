import 'dart:convert';
import 'package:http/http.dart' as http;

class Quote {
  final int id;
  final String quote;
  final String author;

  Quote({required this.id, required this.quote, required this.author});

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      id: json['id'],
      quote: json['quote'],
      author: json['author'],
    );
  }
}

class Article {
  final int id;
  final String title;
  final String category;
  final String image;
  final String content;

  Article({
    required this.id,
    required this.title,
    required this.category,
    required this.image,
    required this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'],
      title: json['title'],
      category: json['category'],
      image: json['image'],
      content: json['content'],
    );
  }
}

class MoodHistory {
  final int id;
  final String date;
  final String mood;
  final int stressLevel;
  final int sleepHours;
  final String activity;
  final String note;

  MoodHistory({
    required this.id,
    required this.date,
    required this.mood,
    required this.stressLevel,
    required this.sleepHours,
    required this.activity,
    required this.note,
  });

  factory MoodHistory.fromJson(Map<String, dynamic> json) {
    return MoodHistory(
      id: json['id'],
      date: json['date'],
      mood: json['mood'],
      stressLevel: json['stress_level'],
      sleepHours: json['sleep_hours'],
      activity: json['activity'],
      note: json['note'],
    );
  }
}

class ApiService {
  static const String baseUrl = 'https://69fda7e730ad0a6fd1c13380.mockapi.io/test';

  Future<Map<String, dynamic>> fetchData() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      if (data.isNotEmpty) {
        return data[0];
      }
      return {};
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<List<Quote>> getQuotes() async {
    final data = await fetchData();
    if (data.containsKey('quotes')) {
      return (data['quotes'] as List).map((e) => Quote.fromJson(e)).toList();
    }
    return [];
  }

  Future<List<Article>> getArticles() async {
    final data = await fetchData();
    if (data.containsKey('articles')) {
      return (data['articles'] as List).map((e) => Article.fromJson(e)).toList();
    }
    return [];
  }

  Future<List<MoodHistory>> getMoodHistory() async {
    final data = await fetchData();
    if (data.containsKey('mood_history')) {
      return (data['mood_history'] as List).map((e) => MoodHistory.fromJson(e)).toList();
    }
    return [];
  }
}
