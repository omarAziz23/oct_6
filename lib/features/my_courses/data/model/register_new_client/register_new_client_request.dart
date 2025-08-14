class RegisterNewClientRequest {
  final String ticketPhoneNumber;
  final String ticketCustomerName;
  final String methodOfAcquaintance;
  final String nationalId;
  final String govId;
  final String qualificationId;
  final String branchId;
  final String sectionId;
  final String graduationYear;

  RegisterNewClientRequest({
    required this.ticketPhoneNumber,
    required this.ticketCustomerName,
    required this.methodOfAcquaintance,
    required this.nationalId,
    required this.govId,
    required this.qualificationId,
    required this.branchId,
    required this.sectionId,
    required this.graduationYear,
  });

  Map<String, dynamic> toJson() => {
    'ticket_phone_number': ticketPhoneNumber,
    'ticket_customer_name': ticketCustomerName,
    'method_of_acquaintance': methodOfAcquaintance,
    'national_id': nationalId,
    'gov_id': govId,
    'qualification_id': qualificationId,
    'branch_id': branchId,
    'section_id': sectionId,
    'grauation_year': graduationYear,
  };
}
