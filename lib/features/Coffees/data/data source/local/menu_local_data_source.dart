import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class MenuLocalDataSource {
  static const String boxName='menu';
  static const String versionKey='version';
  static const int currentVersion=1;
  Future<void>saveCoffees(List<Map<String,dynamic>>items)async {
    var box= Hive.box(boxName);
    await box.clear();
    for (var item in items){
      await box.put(item['id'], item);
    }
    await box.put (versionKey, currentVersion);

  }
List<Map<String, dynamic>> getCachedCoffees() {
  final box = Hive.box(boxName);

  if (box.get(versionKey) != currentVersion) {
     box.clear();
    return [];
  }
  final result = <Map<String, dynamic>>[];
  for (final key in box.keys) {
    if (key == versionKey) continue;
    final value = box.get(key);
    if (value is Map) {
      result.add(Map<String, dynamic>.from(value));
    }
  }
  return result;
}




}





