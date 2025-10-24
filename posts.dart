import 'package:http/http.dart' as http;
import 'dart:convert';

class Post {
  final int id;
  final String title;
  final String body;

  Post({required this.id, required this.title, required this.body});

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      title: json['title'],
      body: json['body']
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'body': body,
    };
  }
}

Future<List<Post>> fetchPosts() async {
  final resp = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));

  if (resp.statusCode == 200) {
  final List<dynamic> jsonResponse = jsonDecode(resp.body);
  return jsonResponse.map((item) => Post.fromJson(item)).toList();
  } else {
    throw Exception('Failed to load the data. Status Code: ${resp.statusCode}');
  }
}

Future<Post> createPost(String title, String body) async {
  final response = await http.post(
    Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String, dynamic>{
      'title': title,
      'body': body,
      
    }),
  );

  if (response.statusCode == 201) {
    return Post.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Failed to create post. Status Code: ${response.statusCode}');
  }
}

void main() async {
  try {
    List<dynamic> posts = await fetchPosts();
    for (var post in posts) {
      print('Post ID: ${post['id']}, Title: ${post['title']}');
    }
  } catch (e) {
    print('Error: $e');
  }
}