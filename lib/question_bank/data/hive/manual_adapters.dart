import 'package:hive/hive.dart';
import '../models/question_model.dart';
import '../models/question_set_model.dart';

/// Manual Hive adapters to avoid requiring generated `.g.dart` files.
/// These mirror the generated adapters produced by `build_runner`.

class QuestionModelAdapter extends TypeAdapter<QuestionModel> {
  @override
  final int typeId = 1;

  @override
  QuestionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (var i = 0; i < numOfFields; i++) {
      final field = reader.readByte();
      fields[field] = reader.read();
    }
    return QuestionModel(
      id: fields[0] as String,
      text: fields[1] as String,
      choices: (fields[2] as List).cast<String>(),
      correctIndex: fields[3] as int,
    );
  }

  @override
  void write(BinaryWriter writer, QuestionModel obj) {
    writer.writeByte(4);
    writer.writeByte(0);
    writer.write(obj.id);
    writer.writeByte(1);
    writer.write(obj.text);
    writer.writeByte(2);
    writer.write(obj.choices);
    writer.writeByte(3);
    writer.write(obj.correctIndex);
  }
}

class QuestionSetModelAdapter extends TypeAdapter<QuestionSetModel> {
  @override
  final int typeId = 2;

  @override
  QuestionSetModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (var i = 0; i < numOfFields; i++) {
      final field = reader.readByte();
      fields[field] = reader.read();
    }
    return QuestionSetModel(
      id: fields[0] as String,
      name: fields[1] as String,
      questions: (fields[2] as List).cast<QuestionModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, QuestionSetModel obj) {
    writer.writeByte(3);
    writer.writeByte(0);
    writer.write(obj.id);
    writer.writeByte(1);
    writer.write(obj.name);
    writer.writeByte(2);
    writer.write(obj.questions);
  }
}
