class Quote {
  final String text;
  final String author;

  Quote({required this.text, required this.author});

  factory Quote.fromQuotable(Map<String, dynamic> json) =>
      Quote(text: json['content'] ?? '', author: json['author'] ?? 'Unknown');

  factory Quote.fromZen(Map<String, dynamic> json) =>
      Quote(text: json['q'] ?? '', author: json['a'] ?? 'Unknown');

  Map<String, dynamic> toJson() => {'text': text, 'author': author};

  factory Quote.fromJson(Map<String, dynamic> json) =>
      Quote(text: json['text'] ?? '', author: json['author'] ?? 'Unknown');
}
