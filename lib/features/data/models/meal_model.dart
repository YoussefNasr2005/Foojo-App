class MealModel {
  final String mealName, mealDescrip, mealUrl;
  final double mealRate;

  const MealModel({
    required this.mealName,
    required this.mealDescrip,
    required this.mealUrl,
    required this.mealRate,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': mealName,
      'imageURL': mealUrl,   
      'description': mealDescrip,
      'rate': mealRate,
    };
  }

  factory MealModel.fromMap(Map<String, dynamic> map) {
    return MealModel(
      mealName: map['name'],
      mealUrl: map['imageURL'],
      mealDescrip: map['description'],
      mealRate: map['rate'],
    );
  }
}
