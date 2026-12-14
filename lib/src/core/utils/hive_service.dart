
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

class HiveService {
  late Box<Map> finish;
 final String BoxName = 'finish';

  Future<void> init() async {
    await Hive.initFlutter();
  finish = await  Hive.openBox(BoxName);
  }
}
