import 'package:equatable/equatable.dart';

class Doctor extends Equatable {
  const Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.email,
    required this.phone,
    required this.city,
    required this.clinic,
    required this.imageAsset,
    required this.price,
  });

  final int id;
  final String name;
  final String specialty;
  final String email;
  final String phone;
  final String city;
  final String clinic;
  final String imageAsset;
  final double price;

  @override
  List<Object?> get props => [
    id,
    name,
    specialty,
    email,
    phone,
    city,
    clinic,
    imageAsset,
    price,
  ];
}
