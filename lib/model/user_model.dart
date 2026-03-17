class UserModel{
  String name;
  String email;
  String password;
  String role;
  String phone;

  UserModel({
    required this.name,
    required this.email,
    required this.password,
    required this.role,
    required this.phone
  });

  factory UserModel.fromJson(Map<String , dynamic> map){
    return UserModel(
        name: map["name"] ?? "",
        email: map["email"] ?? "",
        password: map["password"] ?? "",
        role: map["role"] ?? "",
        phone: map["phone"] ?? "");
  }

  Map<String , dynamic> toJson(){
    return {
      "name" : name,
      "email" : email,
      "password" : password,
      "role" : role,
      "phone" : phone
    };
  }
}