import 'dart:convert';

import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/features/authentication/data/models/doctor_model.dart';
import 'package:adot_doctor/features/authentication/data/models/hospital_model.dart';
import 'package:adot_doctor/features/authentication/data/models/login_model.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/change_password_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/doctor_onboarding_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:http/http.dart' as http;

abstract class AuthenticationRemoteDataSource {
  Future<LoginModel> login({
    required LoginParams loginParams,
  });
  Future<void> verifyOtp({
    required String otp,
    required String email,
  });

  Future<void> resetPassword({required String password, required String email});
  Future<void> changePassword({required ChangePasswordParam param});
  Future<void> sendOtp({
    required String email,
  });

  Future<void> doctorOnboarding({required DoctorOnboardingParams params});

  Future<List<HospitalModel>> searchHospitals({required String query});
  Future<HospitalModel> addHospital({required String query});
  Future<DoctorModel> getUserProfile();
}

class AuthenticationRemoteDataSourceImpl
    implements AuthenticationRemoteDataSource {
  AuthenticationRemoteDataSourceImpl({required this.client});
  http.Client client;

  String? get token => UserSimplePrefernce.getToken();

  @override
  Future<LoginModel> login({
    required LoginParams loginParams,
  }) async {
    try {
      final response = await client.post(
        Uri.parse(
          loginUrl,
        ),
        body: json.encode(
            {'password': loginParams.password, 'email': loginParams.email}),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        bool isVerified = responseJson['profile']['isVerified'];
        bool profileComplete = responseJson['profileComplete'];
        if (isVerified && profileComplete) {
          UserSimplePrefernce.setToken(responseJson['tokens']["accessToken"]);
          UserSimplePrefernce.setUserId(responseJson['user']['_id']);
        }

        return LoginModel(
            isVerified: isVerified,
            profileComplete: profileComplete,
            token: responseJson['tokens']["accessToken"]);
      } else {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw ServerException();
    }
  }

  Future<void> resetPassword(
      {required String password, required String email}) async {
    try {
      final response = await client.post(
        Uri.parse(resetPasswordUrl),
        body: json.encode({"email": email, "newPassword": password}),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw ServerException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> sendOtp({required String email}) async {
    try {
      final response = await client.post(
        Uri.parse(sendOtpUrl),
        body: json.encode({"email": email}),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw ServerException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> verifyOtp({required String otp, required String email}) async {
    try {
      final response = await client.post(
        Uri.parse(verifyOtpUrl),
        body: json.encode({"email": email, "otpCode": otp}),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw ServerException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> doctorOnboarding(
      {required DoctorOnboardingParams params}) async {
    try {
      final response = await client.put(
        Uri.parse(updateProfileUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${params.token}',
        },
        body: json.encode({
          "yearOfExperince": params.yearsOfExp,
          "hospitalName": params.currentAffiliation,
          "fieldOfSpecialization": params.fieldOfSpeciality
        }),
      );

      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      } else {
        UserSimplePrefernce.setToken(params.token);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      print(e);
      throw ServerException(errorMessage: e.toString());
    }
  }

  @override
  Future<List<HospitalModel>> searchHospitals({required String query}) async {
    try {
      final response = await client.get(
        Uri.parse(searchHospitalsUrl + query),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      // print(response.body);
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      } else {
        final responseJson = json.decode(response.body)['data'];
        List<HospitalModel> hospitals = [];
        responseJson.forEach((element) {
          hospitals.add(HospitalModel.fromJson(element));
        });
        return hospitals;
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw ServerException(errorMessage: e.toString());
    }
  }

  @override
  Future<HospitalModel> addHospital({required String query}) async {
    try {
      final response = await client.post(
        Uri.parse(searchHospitalsUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({"name": query}),
      );
      print(response.body);
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      } else {
        final responseJson = json.decode(response.body)['data'];
        return HospitalModel.fromJson(responseJson);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw ServerException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> changePassword({required ChangePasswordParam param}) async {
    try {
      final response = await client.put(
        Uri.parse(changePasswordUrl),
        body:
            json.encode({"email": param.email, "newPassword": param.password}),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${param.token}',
        },
      );
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw ServerException(errorMessage: e.toString());
    }
  }

  @override
  Future<DoctorModel> getUserProfile() async {
    try {
      final response = await client.get(
        Uri.parse(getDoctorProfile),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      } else {
        final responseJson = json.decode(response.body)['data'];
        return DoctorModel.fromJson(responseJson);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw ServerException(errorMessage: e.toString());
    }
  }
}
