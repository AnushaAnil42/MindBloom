class AffirmationModel {

 String id;
 String quote;

 AffirmationModel({ required this.id, required this.quote});

 factory AffirmationModel.fromjson(Map< String, dynamic> json ) {
  return AffirmationModel(
    id: json['id'], 
    quote: json['quote']);
 }
}