class AuthModel {
  String? id;
  String email;
  String? password;
  String? name;

  AuthModel({
    this.id,
    required this.email,
    this.password,
    this.name,
  });

  factory AuthModel.fromFirebase(Map<String,dynamic> firebase)=> 
  AuthModel(
          email: firebase['email'] ?? '',
          name: firebase['name']?? '');
  Map<String,dynamic> toFirebase(){
    return{
      'email':email,
      'name':name,
    };
  }
}