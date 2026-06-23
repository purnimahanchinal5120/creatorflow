import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/creator_model.dart';

class CreatorCacheDatasource {
  static const String creatorsKey =
      'cached_creators';

  Future<void> cacheCreators(
      List<CreatorModel> creators) async {

    final prefs =
    await SharedPreferences.getInstance();

    final jsonList = creators
        .map((e) => e.toJson())
        .toList();

    await prefs.setString(
      creatorsKey,
      jsonEncode(jsonList),
    );
  }

  Future<List<CreatorModel>>
  getCachedCreators() async {

    final prefs =
    await SharedPreferences.getInstance();

    final data =
    prefs.getString(creatorsKey);

    if (data == null) {
      return [];
    }

    final decoded =
    jsonDecode(data) as List;

    return decoded
        .map(
          (e) => CreatorModel.fromJson(e),
    )
        .toList();
  }
}