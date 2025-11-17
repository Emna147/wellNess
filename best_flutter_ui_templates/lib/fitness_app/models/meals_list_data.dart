class MealsListData {
  MealsListData({
    this.imagePath = '',
    this.titleTxt = '',
    this.startColor = '',
    this.endColor = '',
    this.meals,
    this.kacl = 0,
  });

  String imagePath;
  String titleTxt;
  String startColor;
  String endColor;
  List<String>? meals;
  int kacl;

  static List<MealsListData> tabIconsList = <MealsListData>[
    MealsListData(
      imagePath: 'assets/fitness_app/breakfast.png',
      titleTxt: 'Breakfast',
      kacl: 485,
      meals: <String>['Oatmeal,', 'Banana,', 'Honey'],
      startColor: '#95B1EE',
      endColor: '#95B1EE',
    ),
    MealsListData(
      imagePath: 'assets/fitness_app/lunch.png',
      titleTxt: 'Lunch',
      kacl: 680,
      meals: <String>['Grilled chicken,', 'Rice,', 'Vegetables'],
      startColor: '#E2F163',
      endColor: '#E2F163',
    ),
    MealsListData(
      imagePath: 'assets/fitness_app/snack.png',
      titleTxt: 'Snack',
      kacl: 285,
      meals: <String>['Greek yogurt,', 'Berries,', 'Almonds'],
      startColor: '#F56E98',
      endColor: '#F56E98',
    ),
    MealsListData(
      imagePath: 'assets/fitness_app/dinner.png',
      titleTxt: 'Dinner',
      kacl: 0,
      meals: <String>['Plan your dinner', '(~600 kcal)'],
      startColor: '#E7F1A8',
      endColor: '#E2F163',
    ),
  ];
}
