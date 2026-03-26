// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_location_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CharacterLocationModelAdapter
    extends TypeAdapter<CharacterLocationModel> {
  @override
  final int typeId = 1;

  @override
  CharacterLocationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CharacterLocationModel(
      name: fields[0] as String,
      url: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CharacterLocationModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.url);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CharacterLocationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CharacterLocationModelImpl _$$CharacterLocationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CharacterLocationModelImpl(
      name: json['name'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$$CharacterLocationModelImplToJson(
        _$CharacterLocationModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'url': instance.url,
    };
