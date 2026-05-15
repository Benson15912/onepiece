import 'package:onepiece/data/models/collection_entry.dart';

abstract class CollectionRepository {
  Future<List<CollectionEntry>> getAll();
  Future<void> upsert(CollectionEntry entry);
  Future<void> remove(String entryId);
}
