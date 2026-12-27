class Deck {
  final String id;
  final String name;
  final String description;
  final int colorValue;

  Deck({
    required this.id,
    required this.name,
    this.description = '',
    this.colorValue = 0xFF4F46E5,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'colorValue': colorValue,
      };

  factory Deck.fromJson(Map<String, dynamic> j) => Deck(
        id: j['id'] as String,
        name: j['name'] as String,
        description: (j['description'] ?? '') as String,
        colorValue: (j['colorValue'] ?? 0xFF4F46E5) as int,
      );
}

class Flashcard {
  final String id;
  final String deckId;
  String topic;
  String front;
  String back;
  String hint;
  int intervalDays;
  double ease;
  int reps;
  int dueMillis;
  String status; // 'new', 'learning', 'mastered'

  Flashcard({
    required this.id,
    required this.deckId,
    this.topic = '',
    required this.front,
    required this.back,
    this.hint = '',
    this.intervalDays = 0,
    this.ease = 2.5,
    this.reps = 0,
    required this.dueMillis,
    this.status = 'new',
  });

  bool get isDue => dueMillis <= DateTime.now().millisecondsSinceEpoch;

  Map<String, dynamic> toJson() => {
        'id': id,
        'deckId': deckId,
        'topic': topic,
        'front': front,
        'back': back,
        'hint': hint,
        'intervalDays': intervalDays,
        'ease': ease,
        'reps': reps,
        'dueMillis': dueMillis,
        'status': status,
      };

  factory Flashcard.fromJson(Map<String, dynamic> j) => Flashcard(
        id: j['id'] as String,
        deckId: j['deckId'] as String,
        topic: (j['topic'] ?? '') as String,
        front: j['front'] as String,
        back: j['back'] as String,
        hint: (j['hint'] ?? '') as String,
        intervalDays: (j['intervalDays'] ?? 0) as int,
        ease: ((j['ease'] ?? 2.5) as num).toDouble(),
        reps: (j['reps'] ?? 0) as int,
        dueMillis: (j['dueMillis'] ?? 0) as int,
        status: (j['status'] ?? 'new') as String,
      );
}

class UploadedNote {
  final String id;
  final String title;
  final String fileType;
  final String text;
  final int wordCount;
  final int createdAtMillis;

  UploadedNote({
    required this.id,
    required this.title,
    required this.fileType,
    required this.text,
    required this.wordCount,
    required this.createdAtMillis,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'fileType': fileType,
        'text': text,
        'wordCount': wordCount,
        'createdAtMillis': createdAtMillis,
      };

  factory UploadedNote.fromJson(Map<String, dynamic> j) => UploadedNote(
        id: j['id'] as String,
        title: j['title'] as String,
        fileType: (j['fileType'] ?? 'TXT') as String,
        text: j['text'] as String,
        wordCount: (j['wordCount'] ?? 0) as int,
        createdAtMillis: (j['createdAtMillis'] ?? 0) as int,
      );
}

class ExtractedDefinition {
  final String term;
  final String definition;
  ExtractedDefinition(this.term, this.definition);
}

class PracticeQuestion {
  final String type;
  final String question;
  final String answer;
  PracticeQuestion({
    required this.type,
    required this.question,
    required this.answer,
  });
}
