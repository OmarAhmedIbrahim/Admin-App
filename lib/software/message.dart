// class Message {
//   String name ;
//   String phone;
//   String email;
//   String description;

//   Message({required this.name , required this.email ,required this.phone ,required this.description});

//   factory Message.fromjson (json){
//     return Message(name: json['name'], email: json['email'], phone: json['phone'], description: json['description']);
//   } 
// }



import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  final String name;
  final String email;
  final String phone;
  final String description;
  final Timestamp timestamp; // Add this field

  Message({
    required this.name,
    required this.email,
    required this.phone,
    required this.description,
    required this.timestamp,
  });

  factory Message.fromjson(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Message(
      name: data['name'],
      email: data['email'],
      phone: data['phone'],
      description: data['description'],
      timestamp: data['timestamp'], // Make sure this exists in Firestore
    );
  }
}