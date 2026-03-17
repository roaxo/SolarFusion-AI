class RequestModel {
  final int id;
  final int numberOfHighDevices;
  final int numberOfHomeResidents;
  final double roofArea;
  final double placeArea;
  final double lng;
  final double lat;
  final String placeType;
  final String requestStatus;
  final String address;
  final String owner;
  final DateTime? approvedDate;

  RequestModel({
    required this.id,
    required this.numberOfHighDevices,
    required this.numberOfHomeResidents,
    required this.roofArea,
    required this.placeArea,
    required this.lng,
    required this.lat,
    required this.placeType,
    required this.requestStatus,
    required this.address,
    required this.owner,
    this.approvedDate,
  });

  factory RequestModel.fromJson(Map<String, dynamic> json) {
    return RequestModel(
      id: json['id'] ?? 0,
      numberOfHighDevices: json['numberOfhighDeviceNumber'] ?? 0,
      numberOfHomeResidents: json['numberOfHomeResident'] ?? 0,
      roofArea: (json['roofArea'] as num).toDouble(),
      placeArea: (json['placeArea'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      lat: (json['lat'] as num).toDouble(),
      placeType: json['placeType'] ?? "",
      requestStatus: json['requestStatus'] ?? "",
      address: json['address'] ?? "",
      owner: json['owner'] ?? "",
      approvedDate: json['approvedDate'] != null 
          ? DateTime.parse(json['approvedDate']) 
          : null,
    );
  }
}