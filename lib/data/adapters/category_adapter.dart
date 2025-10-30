import 'package:hive/hive.dart';
import '../models/responses/CategoryResponse.dart';

class CategoryAdapter extends TypeAdapter<CategoryResponse> {
  @override
  final int typeId = 0;

  @override
  CategoryResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CategoryResponse(
      id: fields[0] as String? ?? '',
      name: fields[1] as String? ?? '',
      description: fields[2] as String? ?? '',
      isActive: fields[3] as bool? ?? true,
      order: fields[4] as int? ?? 0,
      createdAt: fields[5] as String? ?? '',
      updatedAt: fields[6] as String? ?? '',
      icon: fields[7] as String? ?? '',
    );
  }

  @override
  void write(BinaryWriter writer, CategoryResponse obj) {
    writer
      ..writeByte(8) // Number of fields
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.isActive)
      ..writeByte(4)
      ..write(obj.order)
      ..writeByte(5)
      ..write(obj.createdAt)
      ..writeByte(6)
      ..write(obj.updatedAt)
      ..writeByte(7)
      ..write(obj.icon);
  }
}
