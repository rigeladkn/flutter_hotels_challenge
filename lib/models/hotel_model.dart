class HotelModel{
  String name;
  String country;
  String town;
  String image;
  String description;
  int likes;
  double stars;

  HotelModel({required this.country,
    required this.description,required this.image,
    required this.name,required this.town, required this.likes,required this.stars});
}