import '../base/base_model.dart';

/// TODO: Implement Donation Model
/// Represents a donation/tithe transaction
/// 
/// Properties to add:
/// - userId: String
/// - amount: double
/// - currency: String
/// - type: DonationType (tithe, offering, project)
/// - recipientId: String (church, conference, project)
/// - recipientName: String
/// - recipientLevel: HierarchyLevel
/// - splitPercentages: Map<String, double> (e.g., local: 60, conference: 40)
/// - isRecurring: bool
/// - recurringFrequency: RecurringFrequency
/// - paymentMethod: PaymentMethod
/// - transactionId: String
/// - status: TransactionStatus
/// - receiptUrl: String
/// - notes: String
/// - taxDeductible: bool
class DonationModel extends BaseModel {
  DonationModel({
    super.id,
    super.createdAt,
    super.updatedAt,
  });
  
  factory DonationModel.fromJson(Map<String, dynamic> json) {
    // TODO: Implement fromJson
    return DonationModel();
  }
  
  @override
  Map<String, dynamic> toJson() {
    // TODO: Implement toJson
    return {};
  }
}