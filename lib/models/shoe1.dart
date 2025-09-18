class Shoe1 {
  String name;
  String price;
  String imagePath;
  String description;
  String rating;
  String? referenceId;

  static const collectionName = 'products';
  static const colName = 'name';
  static const colPrice = 'price';
  static const colImagePath = 'imagePath';
  static const colDescription = 'description';
  static const colRating = 'rating';

  Shoe1({
    required this.name,
    required this.price,
    required this.imagePath,
    required this.description,
    required this.rating,
    required this.referenceId,
  });

  Map<String, dynamic> toMap() {
    var mapData = <String, dynamic>{
      colName: name,
      colPrice: price,
      colImagePath: imagePath,
      colDescription: description,
      colRating: rating,
    };
    return mapData;
  }

  Map<String, dynamic> toJson() {
    var jsonData = <String, dynamic>{
      colName: name,
      colPrice: price,
      colImagePath: imagePath,
      colDescription: description,
      colRating: rating,
    };
    return jsonData;
  }

  String get _name => name;
  String get _price => price;
  String get _imagePath => imagePath;
  String get _description => description;
  String get _rating => rating;
}
