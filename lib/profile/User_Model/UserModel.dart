class UserModel {

  String name;
  String email;
  String image;

  UserModel({
    required this.name,
    required this.email,
    required this.image,
  });

  Map<String,dynamic> toMap(){
    return{
      "name":name,
      "email":email,
      "image":image,
    };
  }

  factory UserModel.fromMap(Map<String,dynamic> map){
    return UserModel(
      name: map["name"],
      email: map["email"],
      image: map["image"],
    );
  }

}