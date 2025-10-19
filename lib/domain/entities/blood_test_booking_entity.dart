import 'package:equatable/equatable.dart';

enum TestStatus { pending, accepted, reached, completed, delivered }

class BloodTestBookingEntity extends Equatable {
  final String id;
  final String userId;
  final String labId;
  final String testName;
  final String testDescription;
  final double price;
  final TestStatus status;
  final DateTime scheduledDate;
  final DateTime? completedDate;
  final String? otp;
  final DateTime createdAt;
  final DateTime updatedAt;

  // User Details
  final String userName;
  final String userPhone;
  final String userAddress;
  final double? userLatitude;
  final double? userLongitude;

  // Lab Details
  final String labName;
  final String labPhone;
  final String labAddress;
  final double? labLatitude;
  final double? labLongitude;

  const BloodTestBookingEntity({
    required this.id,
    required this.userId,
    required this.labId,
    required this.testName,
    required this.testDescription,
    required this.price,
    required this.status,
    required this.scheduledDate,
    this.completedDate,
    this.otp,
    required this.createdAt,
    required this.updatedAt,
    required this.userName,
    required this.userPhone,
    required this.userAddress,
    this.userLatitude,
    this.userLongitude,
    required this.labName,
    required this.labPhone,
    required this.labAddress,
    this.labLatitude,
    this.labLongitude,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        labId,
        testName,
        testDescription,
        price,
        status,
        scheduledDate,
        completedDate,
        otp,
        createdAt,
        updatedAt,
        userName,
        userPhone,
        userAddress,
        userLatitude,
        userLongitude,
        labName,
        labPhone,
        labAddress,
        labLatitude,
        labLongitude,
      ];
}
