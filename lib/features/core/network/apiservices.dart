import 'dart:convert';
import 'dart:io';
import 'package:athah_growth/features/core/model/CeatePayment/createPaymentResponse.dart';
import 'package:athah_growth/features/core/model/CeatePayment/erifyPayment.dart';
import 'package:athah_growth/features/core/model/advice_category/advice_categoory_response.dart';
import 'package:athah_growth/features/core/model/advice_expert_response/advice_expert_response.dart';
import 'package:athah_growth/features/core/model/appliedJobResponse/appliedJobResponse.dart';
import 'package:athah_growth/features/core/model/category_wise_job_response/categoryWiseJobResponse.dart';
import 'package:athah_growth/features/core/model/category_wise_productResponse/productResponse.dart';
import 'package:athah_growth/features/core/model/city_response/city_response.dart';
import 'package:athah_growth/features/core/model/commonResponse/commonResponse.dart';
import 'package:athah_growth/features/core/model/expertDetailsResponse/expertDetils.dart';
import 'package:athah_growth/features/core/model/jobDetailsResponse/jobDetailsResponse.dart';
import 'package:athah_growth/features/core/model/loginResponse/loginResponse.dart';
import 'package:athah_growth/features/core/model/market_place_category_response/market_placeCategoryReaponae.dart';
import 'package:athah_growth/features/core/model/matchDetailsResponse/matchDetailsResponse.dart';
import 'package:athah_growth/features/core/model/mtchesListResponse/matchesListResponse.dart';
import 'package:athah_growth/features/core/model/myExpertResponse/my_exprt_response.dart';
import 'package:athah_growth/features/core/model/myProductResponse/myProductResponse.dart';
import 'package:athah_growth/features/core/model/mySubscriptionResponse/mySubscription.dart';
import 'package:athah_growth/features/core/model/mymatchResponse/myMatchResponse.dart';
import 'package:athah_growth/features/core/model/notificationResponse/notificationResponse.dart';
import 'package:athah_growth/features/core/model/productDetailsResponse/productDetailsResponse.dart';
import 'package:athah_growth/features/core/model/profileProgressResponse/profileProgressResponse.dart';
import 'package:athah_growth/features/core/model/profileResponse/profileResponse.dart';
import 'package:athah_growth/features/core/model/profile_status_response/profile_status_response.dart';
import 'package:athah_growth/features/core/model/responseReferral/responseReferral.dart';
import 'package:athah_growth/features/core/model/sentReceivedInterestResponse/sentReceiveInterestResponse.dart';
import 'package:athah_growth/features/core/model/sessionbookingResponse/sessionBookingResponse.dart';
import 'package:athah_growth/features/core/model/signupResponse/signup_response.dart';
import 'package:athah_growth/features/core/model/subCategoryResponse/subCategoryResponse.dart';
import 'package:athah_growth/features/core/model/subscriptionResponse/subscription_response.dart';
import 'package:athah_growth/features/core/model/verifyOtpResponse/verify_otp_response.dart';
import 'package:athah_growth/features/core/model/welcome_response/welcomeResponse.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../model/state_response/state_response.dart';


class ApiService {
  static const String baseUrl = "https://api.adminpanel.tech/api"; // Change this
  //static const String token = "Asd5gtNc9jgSN380"; // Change this

  Future<LoginResponse> getLogin(String mobile) async {
    String url = "$baseUrl/auth/otp/send";
    try {
      var response = await http.post(
        Uri.parse(url),
        body: jsonEncode({
          "mobile": mobile,
        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return LoginResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return LoginResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return LoginResponse(success: false, message: e.toString());
    }
  }

  Future<SignupResponse> getSignup(String fullName,String mobile,String email,String password,String referralCode,String gender) async {
    String url = "$baseUrl/auth/register";
    try {
      var response = await http.post(
        Uri.parse(url),
        body: jsonEncode({
          "fullName": fullName,
          "mobile": mobile,
          "email": email,
          "password": password,
          "referralCode": referralCode,
          "gender": gender
        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return SignupResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return SignupResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return SignupResponse(success: false, message: e.toString());
    }
  }
  Future<VerifyOtpResponse> getVerifyOp(String otp,String mobile,String deviceId,String fcmToken) async {
    String url = "$baseUrl/auth/otp/verify";
    try {
      var response = await http.post(
        Uri.parse(url),
        body: jsonEncode({
          "mobile": mobile,
          "code": otp,
          "deviceId": deviceId,
          "fcmToken": fcmToken
        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return VerifyOtpResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return VerifyOtpResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return VerifyOtpResponse(success: false, message: e.toString());
    }
  }

  Future<AdviceCategoryResponse> adviceCategory(String token) async {
    String url = "$baseUrl/advice/categories";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("Advice category API Response: ${response.body}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return AdviceCategoryResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return AdviceCategoryResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("Advice category API exception: ${e.toString()}");
      return AdviceCategoryResponse(success: false,data: null);
    }
  }
  Future<AdviceExpertResponse> adviceExpertApi(String catgory,String token,String state,String city,String experience,String fee_range) async {
    String url = "$baseUrl/advice/experts?categoryId=$catgory&state=$state&city=$city&experience=$experience&fee_range=$fee_range";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("Expert advice URL: $url");

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return AdviceExpertResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return AdviceExpertResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("advice_expert list exception: ${e.toString()}");
      return AdviceExpertResponse(success: false,data: null);
    }
  }
  Future<ExpertDetailsResponse> ExpertDetailsApi(String expertId,String token) async {
    String url = "$baseUrl/advice/experts/$expertId";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return ExpertDetailsResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return ExpertDetailsResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return ExpertDetailsResponse(success: false,data: null);
    }
  }

  Future<WelcomeResponse> WelcomeApi() async {
    String url = "$baseUrl/public/banners";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",

        },
      );
      print("Welcome API Response: ${response.body}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return WelcomeResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return WelcomeResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return WelcomeResponse(success: false,data: null);
    }
  }

  Future<CommonResponse> updateCareerApi(String occupation,String companyName,String designation,String annualIncome,String workLocation,String workExperience,String employmentType,String token) async {
    String url = "$baseUrl/user/profile/career";
    try {
      var response = await http.put(
        Uri.parse(url),
        body: jsonEncode({
          "occupation": occupation,
          "companyName": companyName,
          "designation": designation,
          "annualIncome": annualIncome,
          "workLocation": workLocation,
          "workExperience": workExperience,
          "employmentType": employmentType,
        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }

  Future<CommonResponse> updatePersonalDetailsApi(String fullName,String gender,String dateOfBirth,String religion,String community,String motherTongue,String height,String maritalStatus,String profileCreatedFor,String country,String state,String currentCity,String degree,String occupation,String token) async {
    String url = "$baseUrl/user/profile";
    try {
      var response = await http.put(
        Uri.parse(url),
        body: jsonEncode({
          "fullName": fullName,
          "gender": gender,
          "dateOfBirth": dateOfBirth,
          "religion": religion,
          "community": community,
          "motherTongue": motherTongue,
          "height": height,
          "maritalStatus": maritalStatus,
          "profileCreatedFor": profileCreatedFor,
          "country": country,
          "state": state,
          "currentCity": currentCity,
          "degree": degree,
          "occupation": occupation,
        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }

  Future<CommonResponse> personalityAndLifeCycleApi(String about,List<String> selectedHobbies,List<String> selectedInterests,List<String> selectedLanguages,String selectedDiet,String selectedSmoking,String selectedDrinking,String token) async {
    String url = "$baseUrl/user/profile/lifestyle";
    try {
      var response = await http.put(
        Uri.parse(url),
        body: jsonEncode({
          "aboutMe":
          about.trim(),

          "hobbies":
          selectedHobbies.toList(),

          "interests":
          selectedInterests.toList(),

          "languagesKnown":
          selectedLanguages.toList(),

          "dietPreference":
          selectedDiet,

          "smoking":
          selectedSmoking,

          "drinking":
          selectedDrinking,
        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }

  Future<CommonResponse> photosApi(File? profilePhoto,List<File> uploadPhotos,String token) async {
    String url = "$baseUrl/user/profile/photos";
    try {

      var request = http.MultipartRequest(
        'POST',
        Uri.parse(url),
      );

      request.headers.addAll({
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      });

      request.files.add(
        await http.MultipartFile.fromPath(
          'profilePhoto', // Aadhaar Front
          profilePhoto!.path,
        ),
      );

      for (File photo in uploadPhotos) {
        request.files.add(
          await http.MultipartFile.fromPath(
            "additionalPhotos", // API key
            photo.path,
          ),
        );
      }


      var response = await request.send();
      var responseBody = await response.stream.bytesToString();

      print("✅ Status Code: ${response.statusCode}");
      print("✅photos Response Body: $responseBody");


      final jsonResponse = json.decode(responseBody);
      return CommonResponse.fromJson(jsonResponse);

    } catch (e) {
      return CommonResponse( message: e.toString());
    }
  }

  Future<CommonResponse> VerificationDocApi(File? aadharFile,File? panFile,File? passportFile,List<File> uploadPhotos,String token) async {
    String url = "$baseUrl/user/profile/verification";
    try {

      var request = http.MultipartRequest(
        'POST',
        Uri.parse(url),
      );

      request.headers.addAll({
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      });

      request.fields['docTypes'] =
      '["aadhaar","pan","passport"]';

      for (File photo in uploadPhotos) {
        request.files.add(
          await http.MultipartFile.fromPath(
            "documents", // API key
            photo.path,
          ),
        );
      }


      var response = await request.send();
      var responseBody = await response.stream.bytesToString();

      print("Fields: ${request.fields}");
      print("Files Count: ${request.files.length}");

      for (var file in request.files) {
        print("File Key: ${file.field}");
      }


      print("✅ Status Code: ${response.statusCode}");
      print("✅document verification Response Body: $responseBody");


      final jsonResponse = json.decode(responseBody);
      return CommonResponse.fromJson(jsonResponse);

    } catch (e) {
      return CommonResponse( message: e.toString());
    }
  }

  Future<ProfileProgressResponse> ProfileProgreeeApi(String token) async {
    String url = "$baseUrl/user/profile/progress";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return ProfileProgressResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return ProfileProgressResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return ProfileProgressResponse(success: false,data: null);
    }
  }

  Future<MatchetListResponse> MatchesApi(
      int start,
      int end,
      String filter,
      String token, {
        String? state,
        String? city,
        String? religion,
        String? caste,
        String? maritalStatus,
        String? education,
        String? income,
        String? hobby,
        String? interest,
        String? occupation,
        String? employmentType,
      }) async {

    final queryParams = {
      "page": start.toString(),
      "limit": end.toString(),
      "filter": filter,

      if (state != null && state.isNotEmpty)
        "state": state,

      if (city != null && city.isNotEmpty)
        "city": city,

      if (religion != null && religion.isNotEmpty)
        "religion": religion,

      if (caste != null && caste.isNotEmpty)
        "caste": caste,

      if (maritalStatus != null && maritalStatus.isNotEmpty)
        "maritalStatus": maritalStatus,

      if (education != null && education.isNotEmpty)
        "education": education,

      if (income != null && income.isNotEmpty)
        "income": income,

      if (hobby != null && hobby.isNotEmpty)
        "hobby": hobby,

      if (interest != null && interest.isNotEmpty)
        "interest": interest,

      if (occupation != null && occupation.isNotEmpty)
        "occupation": occupation,

      if (employmentType != null && employmentType.isNotEmpty)
        "employmentType": employmentType,
    };

    final uri = Uri.parse("$baseUrl/matrimonial/matches")
        .replace(queryParameters: queryParams);

    try {
      var response = await http.get(
        uri,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("Matrimonial Request URL : $uri");
      print("Response : ${response.body}");

      var jsonResponse = jsonDecode(response.body);

      return MatchetListResponse.fromJson(jsonResponse);

    } catch (e) {

      print(e);

      return MatchetListResponse(
        success: false,
        data: null,
      );
    }
  }
  Future<MarketplaceCategoryResponse> MarketPlaceCategoryApi() async {
    String url = "$baseUrl/public/categories?module=marketplace";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",

        },
      );
      print("Category API Response: ${response.body}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return MarketplaceCategoryResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return MarketplaceCategoryResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return MarketplaceCategoryResponse(success: false,data: null);
    }
  }

  Future<MarketplaceCategoryResponse> JobCategoryApi() async {
    String url = "$baseUrl/public/categories?module=jobs";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",

        },
      );
      print("Welcome API Response: ${response.body}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return MarketplaceCategoryResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return MarketplaceCategoryResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return MarketplaceCategoryResponse(success: false,data: null);
    }
  }

  Future<ProductResponse> MarketPlaceProductApi(String subCatId,String categoryId,String token,String state,String city,String sort,String minPrice,String maxPrice,) async {
    String url = "$baseUrl/marketplace/products?categoryId=$categoryId&page=1&subCategoryId=$subCatId&state=$state&city=$city&sort=$sort&minPrice=$minPrice&maxPrice=$maxPrice";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",

        },
      );
      print("products URL: $url");
      print("products API Response: ${response.body}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return ProductResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return ProductResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print(
        "Product Error : $e",
      );
      return ProductResponse(success: false,data: null);
    }
  }

  Future<Map<String, dynamic>> sellProductApi({
    required String unit,
    required String token,
    required String state,
    required String city,
    required String title,
    required String description,
    required String price,
    required String categoryId,
    required String subCat,
    required String location,
    required List<File> images,
    required File video,
    required int videoDuration,
  }) async {
    try {
      var uri = Uri.parse(
        "$baseUrl/marketplace/products",
      );
      var request =
      http.MultipartRequest(
        "POST",
        uri,
      );

      request.headers.addAll({
        "Authorization": "Bearer $token",
      });

      request.fields["short_description"] = unit;
      request.fields["state"] = state;
      request.fields["city"] = city;
      request.fields["title"] = title;
      request.fields["description"] = description;
      request.fields["price"] = price;
      request.fields["categoryId"] = categoryId;
      request.fields["subCategoryId"] = subCat;
      request.fields["location"] = location;
      request.fields["videoDuration"] =
          videoDuration.toString();

      /// Multiple Images

      for (File image in images) {

        request.files.add(
          await http.MultipartFile.fromPath(
            "images",
            image.path,
          ),
        );
      }

      /// Video

      request.files.add(
        await http.MultipartFile.fromPath(
          "video",
          video.path,
        ),
      );

      print("Fields => ${request.fields}");
      print("Images => ${images.length}");
      print("Video => ${video.path}");

      var response =
      await request.send();

      var responseBody =
      await response.stream.bytesToString();

      print(
        "Sell Product Response => $responseBody",
      );

      return jsonDecode(responseBody);

    } catch (e) {

      print(
        "Sell Product Error => $e",
      );

      return {
        "success": false,
        "message": e.toString(),
      };
    }
  }

  Future<CommonResponse> applyforAdviceExpertApi(String state,String city,String category,String expertise,int experience,int fee,String description,  File images,
       File video,String token) async {
    try {
      var uri = Uri.parse(
        "$baseUrl/advice/experts/apply",
      );
      var request =
      http.MultipartRequest(
        "POST",
        uri,
      );

      request.headers.addAll({
        "Authorization": "Bearer $token",
      });

      request.fields["state"] = state;
      request.fields["city"] = city;
      request.fields["categoryId"] = category;
      request.fields["expertise"] = expertise;
      request.fields["experienceYears"] = experience.toString();
      request.fields["consultationFee"] = fee.toString();
      request.fields["description"] = description;

      /// Multiple Images

      request.files.add(
        await http.MultipartFile.fromPath(
          "image",
          images.path,
        ),
      );

      /// Video

      request.files.add(
        await http.MultipartFile.fromPath(
          "video",
          video.path,
        ),
      );

      print("Fields => ${request.fields}");
      print("Images => ${images.length}");
      print("Video => ${video.path}");

      var response =
      await request.send();

      var responseBody =
      await response.stream.bytesToString();
      print(
        "Sell Product Response => $responseBody",
      );

      if (response.statusCode == 201) {
        var jsonResponse = jsonDecode(responseBody);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(responseBody);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }

  Future<CommonResponse> PostJobApi(String title,String description,String category,String state,String city,String location,int salaryMin,int salaryMax,String experienceRequired,List<String> skills,String token) async {
    String url = "$baseUrl/jobs";
    try {
      var response = await http.post(
        Uri.parse(url),
        body: jsonEncode({
          "title":
          title,

          "description":
          description,

          "category":
          category,
          "state":
          state,

          "city":
          city,

          "location":
          location,

          "salaryMin":
          salaryMin,

          "salaryMax":
          salaryMax,

          "experienceRequired":
          experienceRequired,

          "skills":
          skills,



        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 201) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }


  Future<CategoryWiseJobResponse> CategoryWiseJobApi(String category,int start,int end,String token,String state, String city,String experience,String salary_range,) async {
    String url = "$baseUrl/jobs?category=$category&page=$start&limit=$end&state=$state&city=$city&experience=$experience&salary_range=$salary_range";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅ Category wise Job Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      print("✅ Job URL : $url");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CategoryWiseJobResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CategoryWiseJobResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return CategoryWiseJobResponse(success: false,data: null);
    }
  }

  Future<ProfileStatusResponse> ProfileStatusApi(String token) async {
    String url = "$baseUrl/user/profile/status";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅ Match Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return ProfileStatusResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return ProfileStatusResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return ProfileStatusResponse(success: false,data: null);
    }
  }


  Future<CommonResponse> SendInterestApi(String matchId,String token) async {
    String url = "$baseUrl/matrimonial/interest/$matchId";
    try {
      var response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }


  Future<SubscriptionResponse> subscriptionPlanApi(String token) async {
    String url = "$baseUrl/public/plans";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅ SubscriptionPlan Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return SubscriptionResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return SubscriptionResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return SubscriptionResponse(success: false,data: null);
    }
  }

  Future<StateResponse> stateApi(String token) async {
    String url = "$baseUrl/location/states";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅ State Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return StateResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return StateResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return StateResponse(success: false,data: null);
    }
  }

  Future<CityResponse> cityApi(String token,String state) async {
    String url = "$baseUrl/location/districts?state=$state";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅ City Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CityResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CityResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return CityResponse(success: false,data: null);
    }
  }

  Future<CommonResponse> applyJobApi(String jobId,String token) async {
    String url = "$baseUrl/jobs/$jobId/apply";
    try {
      var response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }

  Future<CommonResponse> saveJobApi(String jobId,String token) async {
    String url = "$baseUrl/jobs/$jobId/save";
    try {
      var response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }

  Future<CommonResponse> bookAdviceApi(String time,String expertId,String scheduledAt,String mode,String token) async {
    String url = "$baseUrl/advice/bookings";
    try {
      var response = await http.post(
        Uri.parse(url),
        body: jsonEncode({
          "expertId":
          expertId,

          "time":
          time,

          "scheduledAt":
          scheduledAt,

          "mode":
          mode,


        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 201) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }
  Future<CreatePaymentResponse> CreatePaymentApi(String purpose,String planId,String referenceId,String gateway,String couponCode,String token) async {
    String url = "$baseUrl/payments/order";
    try {
      var response = await http.post(
        Uri.parse(url),
        body: jsonEncode({
          "purpose":
          purpose,

          "planId":
          planId,

          "referenceId":
          referenceId,

          "gateway":
          gateway,

          "couponCode":
          couponCode,

        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 201) {
        var jsonResponse = jsonDecode(response.body);
        return CreatePaymentResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CreatePaymentResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CreatePaymentResponse(success: false);
    }
  }

  Future<VerifyPaymentPaymentResponse> verifyPaymentApi(String paymentId,String gatewayPaymentId,bool success,String token) async {
    String url = "$baseUrl/payments/verify";
    try {
      var response = await http.post(
        Uri.parse(url),
        body: jsonEncode({
          "paymentId":
          paymentId,

          "gatewayPaymentId":
          gatewayPaymentId,

          "success":
          success,


        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 201) {
        var jsonResponse = jsonDecode(response.body);
        return VerifyPaymentPaymentResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return VerifyPaymentPaymentResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return VerifyPaymentPaymentResponse(success: false, message: e.toString());
    }
  }

  Future<CommonResponse> updateKYCApi({
    required String token,
    required String docType,
    required String docNumber,
    required File front,
    required File back,
    required File selfie,

  }) async {

    String url = "$baseUrl/user/kyc";

    try {

      var request = http.MultipartRequest(
        "POST",
        Uri.parse(url),
      );

      request.headers.addAll({
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      });

      request.fields["docType"] = docType;
      request.fields["docNumber"] = docNumber;

      request.files.add(
        await http.MultipartFile.fromPath(
          "front",
          front.path,
        ),
      );

      request.files.add(
        await http.MultipartFile.fromPath(
          "back",
          back.path,
        ),
      );

      request.files.add(
        await http.MultipartFile.fromPath(
          "selfie",
          selfie.path,
        ),
      );

      print("Fields => ${request.fields}");
      print("Files => ${request.files.length}");

      var response = await request.send();

      var body = await response.stream.bytesToString();

      print(body);

      return CommonResponse.fromJson(
        jsonDecode(body),
      );

    } catch (e) {

      return CommonResponse(
        success: false,
        message: e.toString(),
      );
    }
  }

  Future<CommonResponse> signupSalesManagerApi(String fullName,String mobile,String email,String freferralCode,String aadhaarNumber,String panNumber,  File adhar_img,
      File pan_img) async {
    try {
      var uri = Uri.parse(
        "$baseUrl/auth/executive/register",
      );
      var request =
      http.MultipartRequest(
        "POST",
        uri,
      );

      request.headers.addAll({
        "Content-Type": "application/json",
        "Accept": "application/json",
      });

      request.fields["fullName"] = fullName;
      request.fields["mobile"] = mobile;
      request.fields["email"] = email;
      request.fields["referralCode"] = freferralCode;
      request.fields["aadhaarNumber"] = aadhaarNumber;
      request.fields["panNumber"] = panNumber;

      /// Multiple Images

      request.files.add(
        await http.MultipartFile.fromPath(
          "aadhaar",
          adhar_img.path,
        ),
      );

      /// Video

      request.files.add(
        await http.MultipartFile.fromPath(
          "pan",
          pan_img.path,
        ),
      );

      print("Fields => ${request.fields}");
      print("adhhar img => ${adhar_img.length}");
      print("pan img => ${pan_img.path}");

      var response =
      await request.send();

      var responseBody =
      await response.stream.bytesToString();
      print(
        "SM signup Product Response => $responseBody",
      );

      if (response.statusCode == 201) {
        var jsonResponse = jsonDecode(responseBody);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(responseBody);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }

  Future<ProfileResponse> profileApi(String token) async {
    String url = "$baseUrl/user/profile";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅ Profile Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return ProfileResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return ProfileResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return ProfileResponse(success: false,data: null);
    }
  }
  Future<MySubscriptionResponse> mySubscriptionApi(String token) async {
    String url = "$baseUrl/subscriptions/me";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅ My Subscripion Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return MySubscriptionResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return MySubscriptionResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return MySubscriptionResponse(success: false,data: null);
    }
  }

  Future<MyReferralResponse> myReferralApi(String token) async {
    String url = "$baseUrl/user/referrals";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅ My Referral Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return MyReferralResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return MyReferralResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return MyReferralResponse(success: false,data: null);
    }
  }

  Future<CommonResponse> withdrawApi(int amount,String upiId,String accountName,String token) async {
    String url = "$baseUrl/user/withdrawals";
    try {
      var response = await http.post(
        Uri.parse(url),
        body: jsonEncode({
          "amount":
          amount,

          "method":
          "upi",

          "upiId":
          upiId,

          "accountName":
          accountName,


        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 201) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }

  Future<SentReceivedInterestResponse> sentReceiveInterestApi(String token) async {
    String url = "$baseUrl/matrimonial/interests";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅ Sent Receive Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return SentReceivedInterestResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return SentReceivedInterestResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return SentReceivedInterestResponse(success: false,data: null);
    }
  }

  Future<MyMatchResponse> myMatchApi(String token) async {
    String url = "$baseUrl/matrimonial/connections";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅ My Match Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return MyMatchResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return MyMatchResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return MyMatchResponse(success: false,data: null);
    }
  }

  Future<CommonResponse> acceptRejectInterestApi(String status,String interestId,String token) async {
    String url = "$baseUrl/matrimonial/interest/$interestId";
    try {
      var response = await http.put(
        Uri.parse(url),
        body: jsonEncode({
          "status": status,
        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("✅ Accept Reject Interest Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }

  Future<MatchDetailsResponse> matchDetailsApi(String matchId,String token) async {
    String url = "$baseUrl/matrimonial/matches/$matchId";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅Match Details Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return MatchDetailsResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return MatchDetailsResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return MatchDetailsResponse(success: false,data: null);
    }
  }

  Future<AppliedJobResponse> appliedJobApi(String token) async {
    String url = "$baseUrl/jobs/me/applications";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅Applied Job Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return AppliedJobResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return AppliedJobResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return AppliedJobResponse(success: false,data: null);
    }
  }
  Future<MyProductResponse> myProductApi(String token) async {
    String url = "$baseUrl/marketplace/my-products";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅My Product Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return MyProductResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return MyProductResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return MyProductResponse(success: false,data: null);
    }
  }

  Future<CommonResponse> deleteProductApi(String productid,String token) async {
    String url = "$baseUrl/marketplace/products/$productid";
    try {
      var response = await http.delete(
        Uri.parse(url),

        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("✅ delete Product Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }
  Future<CommonResponse> markAsSoldApi(String productid,String token) async {
    String url = "$baseUrl/marketplace/products/$productid/sold";
    try {
      var response = await http.put(
        Uri.parse(url),

        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("✅ sold Product Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }

  Future<MySessionBookingResponse> mySessionBookingApi(String token) async {
    String url = "$baseUrl/advice/bookings";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅My session Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return MySessionBookingResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return MySessionBookingResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return MySessionBookingResponse(success: false,data: null);
    }
  }

  Future<CommonResponse> giveReviewApi(String ratingGiven,String review,String bookingId,String token) async {
    String url = "$baseUrl/advice/bookings/$bookingId/review";
    try {
      var response = await http.put(
        Uri.parse(url),

        body: jsonEncode({
          "ratingGiven": ratingGiven,
          "review": review,
        }),


        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("✅ review Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }

  Future<CommonResponse> deletejobApi(String jobID,String token) async {
    String url = "$baseUrl/jobs/$jobID";
    try {
      var response = await http.delete(
        Uri.parse(url),

        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("✅ delete Job Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }

  Future<JobDetailsResponse> jobDetailsApi(String jobId,String token) async {
    String url = "$baseUrl/jobs/$jobId";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅Job Details Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return JobDetailsResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return JobDetailsResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return JobDetailsResponse(success: false,data: null);
    }
  }

  Future<SubCategoryResponse> getSubCategoryApi(String category,String token) async {
    String url = "$baseUrl/public/subcategories?categoryId=$category";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅Sub category Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return SubCategoryResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return SubCategoryResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return SubCategoryResponse(success: false,data: null);
    }
  }

  Future<ProductDetailsResponse> productDetaisApi(String productId,String token) async {
    String url = "$baseUrl/marketplace/products/$productId";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅Product Details Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return ProductDetailsResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return ProductDetailsResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return ProductDetailsResponse(success: false,data: null);
    }
  }

  Future<NotificationResponse> notificationApi(String token) async {
    String url = "$baseUrl/user/notifications";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅ Notification Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return NotificationResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return NotificationResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return NotificationResponse(success: false,data: null);
    }
  }

  Future<void> updateFCMToken(
      String FCMtoken,String deiceId,String token
      ) async {

    final url = "$baseUrl/notifications/fcm-token";

    await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "fcmToken": FCMtoken,
        "deviceId": deiceId,
      }),
    );
  }

  Future<MyExpertResponse> myExpertApi(String token) async {
    String url = "$baseUrl/advice/experts/my?page=1&limit=50";
    try {
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("✅ myExpert Response Body: ${response.body}");
      print("✅ status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return MyExpertResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return MyExpertResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("✅ exception Body: ${e.toString()}");
      return MyExpertResponse(success: false,data: null);
    }
  }

  Future<CommonResponse> scheduleMeetingApi(String meetingUrl,String startDateTime,String endDateTime,String description,String expertId,String token) async {
    String url = "$baseUrl/advice/experts/{$expertId}/schedules";
    try {
      var response = await http.put(
        Uri.parse(url),
        body: jsonEncode({
          "meetingUrl": meetingUrl,
          "startDateTime": startDateTime,
          "endDateTime": endDateTime,
          "description": description,
        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }
  Future<CommonResponse> updateScheduleMeetingApi(String meetingUrl,String startDateTime,String endDateTime,String description,String scheduleId,String token) async {
    String url = "$baseUrl/advice/schedules/{$scheduleId}";
    try {
      var response = await http.put(
        Uri.parse(url),
        body: jsonEncode({
          "meetingUrl": meetingUrl,
          "startDateTime": startDateTime,
          "endDateTime": endDateTime,
          "description": description,
          "status": "scheduled",
        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }

  Future<CommonResponse> invstmentApi(String name,String mobile,String email,String investmentAmount,String description,String token) async {
    String url = "$baseUrl/investment-inquiries";
    final amount = int.parse(investmentAmount);
    try {
      var response = await http.post(
        Uri.parse(url),
        body: jsonEncode({
          "name": name,
          "mobile": mobile,
          "email": email,
          "investmentAmount": amount,
          "description": description,
        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      } else {
        var jsonResponse = jsonDecode(response.body);
        return CommonResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      return CommonResponse(success: false, message: e.toString());
    }
  }



}
