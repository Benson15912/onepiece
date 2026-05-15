import 'package:onepiece/data/mock/mock_data.dart';
import 'package:onepiece/data/models/collection_entry.dart';
import 'package:onepiece/data/repositories/collection_repository.dart';

class MockCollectionRepository implements CollectionRepository {
  final List<CollectionEntry> _entries = List.from(mockCollectionEntries);

  @override
  Future<List<CollectionEntry>> getAll() async => List.unmodifiable(_entries);

  @override
  Future<void> upsert(CollectionEntry entry) async {
    final index = _entries.indexWhere((e) => e.id == entry.id);
    if (index >= 0) {
      _entries[index] = entry;
    } else {
      _entries.add(entry);
    }
  }

  @override
  Future<void> remove(String entryId) async =>
      _entries.removeWhere((e) => e.id == entryId);
}
