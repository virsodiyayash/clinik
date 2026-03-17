class UserLogin{
  String Email;
  String Password;

  UserLogin({
    required this.Email,
    required this.Password
  });

  factory UserLogin.fromJson(Map<String , dynamic> map){
    return UserLogin(Email: map['email'], Password: map['password']);
  }

  Map<String , dynamic> toJson(){
    return {
      "email": Email,
      "password": Password
    };
  }
}