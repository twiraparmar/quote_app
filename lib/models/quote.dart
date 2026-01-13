class Quote {
  final String id;
  final String content;
  final String author;
  final List<String> tags;

  Quote({
    required this.id,
    required this.content,
    required this.author,
    this.tags = const [],
  });

  factory Quote.fromJson(Map<String, dynamic> json) {
    List<String> tagsList = [];
    if (json['tags'] != null) {
      tagsList = List<String>.from(json['tags']);
    }
    
    return Quote(
      id: json['_id'] ?? json['id'] ?? '',
      content: json['content'] ?? '',
      author: json['author'] ?? 'Unknown',
      tags: tagsList,
    );
  }

  // Factory constructor for ZenQuotes API format
  // ZenQuotes format: { "q": "quote text", "a": "author", "h": "html" }
  factory Quote.fromZenQuotesJson(Map<String, dynamic> json) {
    // Generate a unique ID from the quote content hash
    final content = json['q'] ?? '';
    final author = json['a'] ?? 'Unknown';
    final id = 'zen-${content.hashCode}-${DateTime.now().millisecondsSinceEpoch}';
    
    // ZenQuotes doesn't provide tags, so we'll use a default
    return Quote(
      id: id,
      content: content,
      author: author,
      tags: ['inspiration'], // Default tag since ZenQuotes doesn't provide tags
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'content': content,
      'author': author,
      'tags': tags,
    };
  }

  String get category {
    if (tags.isNotEmpty) {
      // Capitalize first letter of first tag
      return tags[0][0].toUpperCase() + tags[0].substring(1);
    }
    return 'Inspiration';
  }

  String get shareText => '"$content" - $author';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Quote && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
