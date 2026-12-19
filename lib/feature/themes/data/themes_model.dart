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

  class Employees{

    String eId;
    String ename;


    Employees({ required this.eId, required this.ename});

    factory Employees.fromJson( Map<String, dynamic> json ) {
      return Employees(
        eId: json['eid'],
        ename: json['ename']);
    }
  }
