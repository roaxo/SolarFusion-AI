class PanelModel  {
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

  PanelModel ({
    required this.id,//
    required this.name,//
    required this.panelSerial,//
    required this.area,//
    required this.lng,
    required this.lat,
    required this.address,//
    required this.price,//
    required this.ability,//
    required this.creationDate,
    required this.owner,//
    required this.ownerId,
    required this.requestId,
  });

  factory PanelModel .fromJson(Map<String, dynamic> json) {
    return PanelModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? "Unknown",
      panelSerial: json['panelSerial'] ?? "",
      area: (json['area'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      lat: (json['lat'] as num).toDouble(),
      address: json['address'] ?? "",
      price: (json['price'] as num).toDouble(),
      ability: (json['ability'] as num).toDouble(),
      creationDate: DateTime.parse(json['creationDate']),
      owner: json['owner'] ?? "",
      ownerId: json['ownerId'] ?? 0,
      requestId: json['requestId'] ?? 0,
    );
  }
}