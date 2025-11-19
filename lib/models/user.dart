class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String profileImage;
  final List<Address> addresses;
  final List<PaymentMethod> paymentMethods;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.addresses,
    required this.paymentMethods,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      profileImage: json['profileImage'],
      addresses: (json['addresses'] as List)
          .map((e) => Address.fromJson(e))
          .toList(),
      paymentMethods: (json['paymentMethods'] as List)
          .map((e) => PaymentMethod.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'profileImage': profileImage,
      'addresses': addresses.map((e) => e.toJson()).toList(),
      'paymentMethods': paymentMethods.map((e) => e.toJson()).toList(),
    };
  }
}

class Address {
  final String id;
  final String title;
  final String street;
  final String city;
  final String state;
  final String zipCode;
  final bool isDefault;

  Address({
    required this.id,
    required this.title,
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.isDefault,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      title: json['title'],
      street: json['street'],
      city: json['city'],
      state: json['state'],
      zipCode: json['zipCode'],
      isDefault: json['isDefault'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'street': street,
      'city': city,
      'state': state,
      'zipCode': zipCode,
      'isDefault': isDefault,
    };
  }

  String get fullAddress => '$street, $city, $state $zipCode';
}

class PaymentMethod {
  final String id;
  final String type;
  final String lastFour;
  final String expiryDate;
  final bool isDefault;

  PaymentMethod({
    required this.id,
    required this.type,
    required this.lastFour,
    required this.expiryDate,
    required this.isDefault,
  });

  factory PaymentMethod.fromJson(Map<String, dynamic> json) {
    return PaymentMethod(
      id: json['id'],
      type: json['type'],
      lastFour: json['lastFour'],
      expiryDate: json['expiryDate'],
      isDefault: json['isDefault'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'lastFour': lastFour,
      'expiryDate': expiryDate,
      'isDefault': isDefault,
    };
  }

  String get displayName => '$type ending in $lastFour';
}