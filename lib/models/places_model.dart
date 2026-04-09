class PlacesModel {
  final int id;
  final String name;
  final String nameLocalization;

  PlacesModel({
    required this.id,
    required this.name,
    required this.nameLocalization,
  });

  factory PlacesModel.fromJson(Map<String, dynamic> json) => PlacesModel(
        id: json['id'],
        name: json['name'],
        nameLocalization: json['nameLocalization'],
      );
}