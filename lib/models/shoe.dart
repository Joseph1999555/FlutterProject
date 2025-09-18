class Shoe {
  String name;
  String price;
  String imagePath;
  String description;
  String rating;
  String referenceId;

  static const collectionName = 'products';
  static const colName = 'name';
  static const colPrice = 'price';
  static const colImagePath = 'imagePath';
  static const colDescription = 'description';
  static const colRating = 'rating';
  static const colReferenceId = 'referenceId';


  Shoe({
    required this.name,
    required this.price,
    required this.imagePath,
    required this.description,
    required this.rating,
    required this.referenceId,
  });

  int? get quantity => null;

  Map<String, dynamic> toMap() {
    var mapData = <String, dynamic>{
      colName: name,
      colPrice: price,
      colImagePath: imagePath,
      colDescription: description,
      colRating: rating,
      colReferenceId: referenceId,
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
      colReferenceId: referenceId,
    };
    return jsonData;
  }

  // String get _name => name;
  // String get _price => price;
  // String get _imagePath => imagePath;
  // String get _description => description;
  // String get _rating => rating;
}
