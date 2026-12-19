import 'package:flutter/material.dart';
import 'package:mind_bloom/feature/affirmations/data/affirmation_model.dart';
import 'package:mind_bloom/feature/affirmations/data/affirmation_service.dart';
import 'package:mind_bloom/feature/affirmations/domain/daily_quote.dart';

class AffirmationProvider  extends ChangeNotifier{

  final DailyQuote _dailyQuote =  DailyQuote();
  final AffirmationService _affirmationService = AffirmationService();

  AffirmationModel? _dailyqt;
  AffirmationModel?  get dailyQuote => _dailyqt ;

  bool isloading = true;


  AffirmationProvider() {
    fetchTodaysQuote();
  }

  //fetch current quote for the day
  Future<void>  fetchTodaysQuote()  async{

    List<AffirmationModel>  quotes = await _affirmationService.loadAffirmations();
    _dailyqt = _dailyQuote.getTodayQuote( quotes);

    isloading = false;
    notifyListeners();
   
  }
}