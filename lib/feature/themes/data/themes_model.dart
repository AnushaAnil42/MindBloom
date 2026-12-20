class ThemeModel {

  final String id;
  final String name;
  final String imgUrl;

  ThemeModel({ required this.id, required this.name, required this.imgUrl});

  factory ThemeModel.fromJson(Map<String, dynamic> json) {
    return ThemeModel(
      id: json['id'],
      name: json['name'],
      imgUrl: json['imgurl'],
    );
  }

}