class ServiceModel {
  final String id;
  final String title;
  final String iconPath;
  ServiceModel({required this.id, required this.title, required this.iconPath});
}

final List<ServiceModel> defaultServices = [
  ServiceModel(
      id: 'dry', title: 'Dry Cleaning', iconPath: 'assets/images/ic_dry.png'),
  ServiceModel(
      id: 'iron', title: 'Ironing', iconPath: 'assets/images/ic_iron.png'),
  ServiceModel(
      id: 'wash', title: 'Washing', iconPath: 'assets/images/ic_wash.png'),
  ServiceModel(
      id: 'hyg', title: 'Hygiene', iconPath: 'assets/images/ic_hygiene.png'),
];
