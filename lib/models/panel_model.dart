class PanelModel {
  final int id;
  final String name;
  final String panelSerial;
  final double area;
  final double lng;
  final double lat;
  final String address;
  final double price;
  final double ability;
  final DateTime creationDate;
  final String owner;
  final int ownerId;
  final int requestId;

  PanelModel({
    required this.id, //
    required this.name, //
    required this.panelSerial, //
    required this.area, //
    required this.lng,
    required this.lat,
    required this.address, //
    required this.price, //
    required this.ability, //
    required this.creationDate,
    required this.owner, //
    required this.ownerId,
    required this.requestId,
  });

  factory PanelModel.fromJson(Map<String, dynamic> json) {
    return PanelModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? "Unknown",
      panelSerial: json['panelSerial'] ?? "",
      area: (json['area'] ?? 0).toDouble(),
      lng: (json['lng'] ?? 0).toDouble(),
      lat: (json['lat'] ?? 0).toDouble(),
      address: json['address'] ?? "",
      price: (json['price'] ?? 0).toDouble(),
      ability: (json['ability'] ?? 0).toDouble(),
      creationDate: json['creationDate'] != null
          ? DateTime.parse(json['creationDate'])
          : DateTime.now(),
      owner: json['owner'] ?? "",
      ownerId: json['ownerId'] ?? 0,
      requestId: json['requestId'] ?? 0,
    );
  }
}
