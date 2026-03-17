import '../base/model/base_model.dart';

extension ListExtensions<T> on List<T>? {
  bool get isNotEmptyOrNull => this != null && this!.isNotEmpty;
  bool get isEmptyOrNull => this == null || this!.isEmpty;

  List<Map<dynamic, dynamic>>? get convertToMapList {
    if (this == null) return null;
    final List<Map<dynamic, dynamic>> items = [];
    for (final item in this!) {
      items.add((item as BaseModel).toJson());
    }
    return items;
  }
}
