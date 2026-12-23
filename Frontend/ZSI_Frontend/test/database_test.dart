import 'package:flutter_test/flutter_test.dart';
import 'package:fish_id_india/shared/models/index.dart';

void main() {
  group('UploadRecord with Metadata Tests', () {
    test('UploadRecord with scientific metadata', () {
      final record = UploadRecord(
        id: 'test-scientific-001',
        imagePath: '/test/scientific_image.jpg',
        timestamp: DateTime(2024, 3, 14),
        identifiedSpecies: 'Bengal Tiger',
        confidence: 0.92,
        habitatType: 'Tropical Forest',
        waterTemperature: 28.5,
        waterDepth: 2.5,
        waterTurbidity: 'Clear',
        behaviors: 'Drinking water',
        observationDateTime: DateTime(2024, 3, 14, 10, 30),
      );

      expect(record.habitatType, equals('Tropical Forest'));
      expect(record.waterTemperature, equals(28.5));
      expect(record.behaviors, equals('Drinking water'));
      expect(record.identifiedSpecies, equals('Bengal Tiger'));
    });

    test('UploadRecord with comments', () {
      final comment = Comment(
        id: 'comment-1',
        recordId: 'record-1',
        userId: 'user-1',
        userName: 'John Doe',
        content: 'Great observation!',
        createdAt: DateTime(2024, 3, 14),
        likes: ['user2', 'user3'],
      );

      expect(comment.content, equals('Great observation!'));
      expect(comment.likeCount, equals(2));
      expect(comment.recordId, equals('record-1'));
    });

    test('CommunityVote tracking', () {
      final vote = CommunityVote(
        userId: 'user-001',
        suggestedSpecies: 'Tiger',
        voteCount: 5,
        createdAt: DateTime(2024, 3, 14),
        voters: ['user1', 'user2', 'user3', 'user4', 'user5'],
      );

      expect(vote.suggestedSpecies, equals('Tiger'));
      expect(vote.voteCount, equals(5));
      expect(vote.voters.length, equals(5));
    });

    test('UploadRecord copyWith method', () {
      final original = UploadRecord(
        id: 'test-001',
        imagePath: '/test/image.jpg',
        timestamp: DateTime(2024, 3, 14),
        identifiedSpecies: 'Tiger',
        confidence: 0.85,
        status: 'pending',
      );

      final updated = original.copyWith(
        status: 'verified',
        verifiedSpecies: 'Bengal Tiger',
      );

      expect(updated.id, equals('test-001'));
      expect(updated.status, equals('verified'));
      expect(updated.verifiedSpecies, equals('Bengal Tiger'));
      expect(updated.identifiedSpecies, equals('Tiger'));
    });
  });
}
