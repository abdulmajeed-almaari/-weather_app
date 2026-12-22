 class City {
  String? name;
  String? country;
  double? latitude;
  double? longitude;
  City({
  required this.name,
  required this.country,
  required this.latitude,
  required this.longitude,
});
factory City.fromJson(Map<String, dynamic> json) {
  return City(
    name: json['name'],
    country: json['country'],
   latitude: (json['latitude'] as num).toDouble(),
longitude: (json['longitude'] as num).toDouble(),
  );
}
}