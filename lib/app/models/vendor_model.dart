class VendorModel {
  VendorModel({
    required this.id,
    required this.businessName,
    required this.ownerName,
    required this.email,
    required this.phone,
    required this.areaName,
    required this.city,
    required this.status,
    required this.yearsInBusiness,
    required this.eventsManaged,
    this.instagramUrl,
    this.websiteUrl,
    required this.isVerified,
    required this.isActive,
    required this.createdAt,
  });

  final int id;
  final String businessName;
  final String ownerName;
  final String email;
  final String phone;
  final String areaName;
  final String city;
  final String status;
  final int yearsInBusiness;
  final int eventsManaged;
  final String? instagramUrl;
  final String? websiteUrl;
  final bool isVerified;
  final bool isActive;
  final String createdAt;

  factory VendorModel.fromJson(Map<String, dynamic> json) {
    return VendorModel(
      id: json['id'] as int? ?? 0,
      businessName: json['businessName'] as String? ?? '',
      ownerName: json['ownerName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      areaName: json['areaName'] as String? ?? '',
      city: json['city'] as String? ?? '',
      status: json['status'] as String? ?? '',
      yearsInBusiness: json['yearsInBusiness'] as int? ?? 0,
      eventsManaged: json['eventsManaged'] as int? ?? 0,
      instagramUrl: json['instagramUrl'] as String?,
      websiteUrl: json['websiteUrl'] as String?,
      isVerified: json['isVerified'] as bool? ?? false,
      isActive: json['isActive'] as bool? ?? false,
      createdAt: json['createdAt'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'businessName': businessName,
      'ownerName': ownerName,
      'email': email,
      'phone': phone,
      'areaName': areaName,
      'city': city,
      'status': status,
      'yearsInBusiness': yearsInBusiness,
      'eventsManaged': eventsManaged,
      'instagramUrl': instagramUrl,
      'websiteUrl': websiteUrl,
      'isVerified': isVerified,
      'isActive': isActive,
      'createdAt': createdAt,
    };
  }
}
