import '../../domain/entities/doctor.dart';

class DoctorModel extends Doctor {
  const DoctorModel({
    required super.id,
    required super.name,
    required super.specialty,
    required super.email,
    required super.phone,
    required super.city,
    required super.clinic,
    required super.imageAsset,
    required super.price,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as int;
    final address = json['address'] as Map<String, dynamic>? ?? const {};
    final company = json['company'] as Map<String, dynamic>? ?? const {};
    const specialties = [
      'General Practitioner',
      'Dental Specialist',
      'Child Specialist',
      'Eye Specialist',
      'Cardiologist',
    ];
    const images = [
      'lib/img/near_doc_1.jpg',
      'lib/img/near_doc_2.jpg',
      'lib/img/home_appoint_doc.jpg',
      'lib/img/appoint_page_doc.jpg',
    ];

    return DoctorModel(
      id: id,
      name: 'Dr. ${json['name'] as String}',
      specialty: specialties[(id - 1) % specialties.length],
      email: json['email'] as String? ?? 'N/A',
      phone: json['phone'] as String? ?? 'N/A',
      city: address['city'] as String? ?? 'Unknown city',
      clinic: company['name'] as String? ?? 'Medical Clinic',
      imageAsset: images[(id - 1) % images.length],
      price: 70 + (id * 10).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'address': {'city': city},
    'company': {'name': clinic},
  };
}
