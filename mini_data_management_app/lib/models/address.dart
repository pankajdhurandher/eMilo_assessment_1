import 'dart:convert';

class Address {
  String city;
  String street;

  Address({required this.city, required this.street});

  Map<String, dynamic> toJson() => {
        'city': city,
        'street': street,
      };

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        city: json['city'],
        street: json['street'],
      );

  @override
  String toString() => '$city, $street';
}