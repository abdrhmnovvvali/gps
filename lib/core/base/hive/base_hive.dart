import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';

import '../../extensions/generic_extensions.dart';
import '../../extensions/list_extensions.dart';

class BaseHive<T> {
  BaseHive._(this._box, this._fromJson);

  final Box<String> _box;
  final T Function(dynamic) _fromJson;

  static const String _key = 'data';
  static final Map<String, BaseHive?> _instances = {};

  static BaseHive<T> getInstance<T>({
    required Box<String> box,
    required T Function(dynamic) fromJson,
  }) {
    if (!_instances.containsKey(box.name)) {
      _instances[box.name] = BaseHive<T>._(box, fromJson);
    }
    return _instances[box.name] as BaseHive<T>;
  }

  Future<bool> saveData(T data) async {
    try {
      await _box.put(_key, json.encode(data.convertToMap));
      await _box.compact();
      return true;
    } catch (e, s) {
      return false;
    }
  }

  T? getData() {
    try {
      final result = _box.get(_key);
      if (result == null) return null;
      final data = json.decode(result);
      return _fromJson(data);
    } catch (e, s) {
      return null;
    }
  }

  Future<bool> saveListData(List<T> dataList) async {
    try {
      await _box.put(_key, json.encode(dataList.convertToMapList ?? []));
      await _box.compact();
      return true;
    } catch (e, s) {
      return false;
    }
  }

  List<T> getListData() {
    try {
      final result = _box.get(_key);
      final List data = result == null ? [] : json.decode(result);
      return data.map((e) => _fromJson(e)).toList();
    } catch (e, s) {
      return [];
    }
  }

  Future<bool> clearData() async {
    try {
      if (_box.isEmpty) return false;
      await _box.clear();
      await _box.compact();
      return true;
    } catch (e, s) {
      return false;
    }
  }
}
