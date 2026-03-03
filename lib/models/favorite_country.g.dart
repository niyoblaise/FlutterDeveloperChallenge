// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_country.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FavoriteCountryAdapter extends TypeAdapter<FavoriteCountry> {
  @override
  final int typeId = 0;

  @override
  FavoriteCountry read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FavoriteCountry(
      cca2: fields[0] as String,
      name: fields[1] as String,
      flagUrl: fields[2] as String,
      capital: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, FavoriteCountry obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.cca2)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.flagUrl)
      ..writeByte(3)
      ..write(obj.capital);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FavoriteCountryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
