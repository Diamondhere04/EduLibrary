class Contact {
  int? id;
  String name;
  String address;
  String phone;
  String email;
  String? photo;

  Contact({
    this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.email,
    this.photo,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'phone': phone,
      'email': email,
      'photo': photo,
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'],
      name: map['name'],
      address: map['address'],
      phone: map['phone'],
      email: map['email'],
      photo: map['photo'],
    );
  }
}