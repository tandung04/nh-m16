// lib/models.dart

class Comic {
  final String id;
  final String title;
  final String coverUrl;
  final String author;
  final String description;

  const Comic({
    required this.id,
    required this.title,
    required this.coverUrl,
    required this.author,
    required this.description,
  });

  // ✅ Dùng khi lưu vào SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'coverUrl': coverUrl,
      'author': author,
      'description': description,
    };
  }

  // ✅ Dùng khi đọc từ SQLite
  factory Comic.fromMap(Map<String, dynamic> map) {
    return Comic(
      id: map['id'] as String,
      title: map['title'] as String,
      coverUrl: map['coverUrl'] as String,
      author: map['author'] as String,
      description: map['description'] as String,
    );
  }
}

class Chapter {
  final String id;
  final String comicId;
  final String name;
  final int number;

  const Chapter({
    required this.id,
    required this.comicId,
    required this.name,
    required this.number,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'comicId': comicId,
      'name': name,
      'number': number,
    };
  }

  factory Chapter.fromMap(Map<String, dynamic> map) {
    return Chapter(
      id: map['id'] as String,
      comicId: map['comicId'] as String,
      name: map['name'] as String,
      number: map['number'] is int
          ? map['number']
          : int.tryParse(map['number'].toString()) ?? 0,
    );
  }
}

class PageImage {
  final String id;
  final String chapterId;
  final int index;
  final String imageUrl;

  const PageImage({
    required this.id,
    required this.chapterId,
    required this.index,
    required this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'chapterId': chapterId,
      'index': index,
      'imageUrl': imageUrl,
    };
  }

  factory PageImage.fromMap(Map<String, dynamic> map) {
    return PageImage(
      id: map['id'] as String,
      chapterId: map['chapterId'] as String,
      index: map['index'] is int
          ? map['index']
          : int.tryParse(map['index'].toString()) ?? 0,
      imageUrl: map['imageUrl'] as String,
    );
  }
}
