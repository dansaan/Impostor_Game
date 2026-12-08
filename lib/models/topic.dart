import 'package:equatable/equatable.dart';

class TopicPair extends Equatable {
  final String id;
  final String category;
  final String realWord;
  final String fakeWord;

  const TopicPair({
    required this.id,
    required this.category,
    required this.realWord,
    required this.fakeWord,
  });

  @override
  List<Object> get props => [id, category, realWord, fakeWord];
}
