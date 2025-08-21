import '../base/base_model.dart';

/// TODO: Implement Vendor Profile Model
/// Represents a vendor/service provider in the marketplace
/// 
/// Properties to add:
/// - userId: String
/// - businessName: String
/// - businessType: ServiceCategory
/// - description: String
/// - services: List<ServiceListing>
/// - products: List<Product>
/// - rating: double
/// - reviewCount: int
/// - churchAffiliation: String
/// - verificationStatus: VerificationStatus
/// - contactInfo: ContactInfo
/// - businessHours: Map<String, TimeRange>
/// - coverImage: String
/// - gallery: List<String>
/// - badges: List<VendorBadge> (e.g., "Baptized Member", "Officer Verified")
class VendorProfileModel extends BaseModel {
  VendorProfileModel({
    super.id,
    super.createdAt,
    super.updatedAt,
  });
  
  factory VendorProfileModel.fromJson(Map<String, dynamic> json) {
    // TODO: Implement fromJson
    return VendorProfileModel();
  }
  
  @override
  Map<String, dynamic> toJson() {
    // TODO: Implement toJson
    return {};
  }
}