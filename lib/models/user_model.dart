class UserModel {
  String name;
  String email;

  UserModel({required this.email, required this.name});

  UserModel.fromJson(Map<String, dynamic> data)
    : this(name: data['name'], email: data['email']);

  Map<String, dynamic> toJson() {
    return {'name': name, 'email': email};
  }
}
