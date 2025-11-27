import 'package:hive/hive.dart';
import 'manual_adapters.dart';
import '../models/question_model.dart';
import '../models/question_set_model.dart';

/// Registers Hive adapters for question models.
/// Uses explicit adapter instances and checks `typeId` to avoid
/// duplicate registration or depending on generated `.g.dart` files.
void registerHiveAdapters() {
  final qAdapter = QuestionModelAdapter();
  final qsAdapter = QuestionSetModelAdapter();

  // Ensure question adapter is registered before question-set adapter
  if (!Hive.isAdapterRegistered(qAdapter.typeId)) {
    Hive.registerAdapter<QuestionModel>(qAdapter);
  }

  if (!Hive.isAdapterRegistered(qsAdapter.typeId)) {
    Hive.registerAdapter<QuestionSetModel>(qsAdapter);
  }
}