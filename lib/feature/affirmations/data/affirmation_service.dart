import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:mind_bloom/feature/affirmations/data/affirmation_model.dart';

class AffirmationService {

 Future<List<AffirmationModel>> loadAffirmations() async {
  
    String response = await rootBundle.loadString('assets/data/affirmations.json');
    final data = json.decode(response);

    List qouteList = data['affirmations'];
    return qouteList.map((qoute) => AffirmationModel.fromjson(qoute) ).toList();
  }
}