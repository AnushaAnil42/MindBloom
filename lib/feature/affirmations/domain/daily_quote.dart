import 'package:mind_bloom/feature/affirmations/data/affirmation_model.dart';

class DailyQuote {
 
 int getDayofYear(DateTime date) {

    final start = DateTime(date.year,1,1); // get the current date details
    return date.difference(start).inDays + 1; // get the diff between current year day to todays date

 }

 AffirmationModel getTodayQuote( List<AffirmationModel> quotes ) {

    if(quotes.isEmpty) {
      throw Exception('No Quotes found');
    }

    final dayOfYear = getDayofYear(DateTime.now());
    final index = (dayOfYear + DateTime.now().year) % quotes.length;

    return quotes[index];
 }
}