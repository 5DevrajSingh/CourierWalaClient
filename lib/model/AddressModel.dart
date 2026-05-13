class AddressModel {
  int? id;
  int userId;
  String addressLine;
  String city;
  String state;
  String pincode;
  String type;
  int isDefault;

  AddressModel({
    this.id,
    required this.userId,
    required this.addressLine,
    required this.city,
    required this.state,
    required this.pincode,
    required this.type,
    required this.isDefault,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'addressLine': addressLine,
      'city': city,
      'state': state,
      'pincode': pincode,
      'type': type,
      'isDefault': isDefault,
    };
  }

  factory AddressModel.fromMap(Map<String, dynamic> map) {
    return AddressModel(
      id: map['id'],
      userId: map['userId'],
      addressLine: map['addressLine'],
      city: map['city'],
      state: map['state'],
      pincode: map['pincode'],
      type: map['type'],
      isDefault: map['isDefault'],
    );
  }
}