import 'package:athah_growth/features/Exepert%20Advice/apply_for_expert.dart';
import 'package:athah_growth/features/Exepert%20Advice/bookedSession.dart';
import 'package:athah_growth/features/buy%20&%20sell/myProductListing.dart';
import 'package:athah_growth/features/buy%20&%20sell/product_details_screen.dart';
import 'package:athah_growth/features/buy%20&%20sell/sell_product_screen.dart';
import 'package:athah_growth/features/core/model/category_wise_productResponse/productResponse.dart';
import 'package:athah_growth/features/dashboard_screen/dashboard.dart';
import 'package:athah_growth/features/investment_screen.dart';
import 'package:athah_growth/features/jobs/add_job_screen.dart';
import 'package:athah_growth/features/jobs/appliedJobScreen.dart';
import 'package:athah_growth/features/jobs/job_details_screen.dart';
import 'package:athah_growth/features/jobs/savedJob.dart';
import 'package:athah_growth/features/loginscreen.dart';
import 'package:athah_growth/features/matrimonial/allMatchProfileScreen.dart';
import 'package:athah_growth/features/matrimonial/career_screen.dart';
import 'package:athah_growth/features/matrimonial/education_screen.dart';
import 'package:athah_growth/features/matrimonial/matrimonial_home_screen.dart';
import 'package:athah_growth/features/matrimonial/myMatchesScreen.dart';
import 'package:athah_growth/features/matrimonial/partner_dashboard/home_screen.dart';
import 'package:athah_growth/features/matrimonial/partner_dashboard/partner_profile_screen.dart';
import 'package:athah_growth/features/matrimonial/personal_details_screen.dart';
import 'package:athah_growth/features/matrimonial/personality_lifestyle_screen.dart';
import 'package:athah_growth/features/matrimonial/photos_screen.dart';
import 'package:athah_growth/features/matrimonial/receivedInterestList.dart';
import 'package:athah_growth/features/matrimonial/sentInterestScreen.dart';
import 'package:athah_growth/features/matrimonial/verification_screen.dart';
import 'package:athah_growth/features/notification/notifictionScreen.dart';
import 'package:athah_growth/features/otp_verification.dart';
import 'package:athah_growth/features/profile/kyc_verification.dart';
import 'package:athah_growth/features/profile/service_helplines.dart';
import 'package:athah_growth/features/referral/My%20referral.dart';
import 'package:athah_growth/features/referral/WithdrawalHistory.dart';
import 'package:athah_growth/features/signup_screen.dart';
import 'package:athah_growth/features/subscription_plan/subscription_screen.dart';
import 'package:athah_growth/features/welcome_screen.dart';
import 'package:athah_growth/localization/languageSelectionScreen.dart';
import 'package:athah_growth/sales%20Manager/salesManagerDashboard.dart';
import 'package:athah_growth/sales%20Manager/sales_manager_signup.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:get/get.dart';

import '../features/Exepert Advice/my_expert.dart';


class AppRoutes {
  static appRoutes() => [

        GetPage(
          name: RouteName.loginScreen,
          page: () => LoginScreen(),
          transitionDuration: Duration(milliseconds: 200),
          transition: Transition.rightToLeft
        ),
    GetPage(
        name: RouteName.otpScreen,
        page: () => OtpScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.welcomeScreen,
        page: () => WelcomeScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.dashboardScreen,
        page: () => DashboardScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.signupScreen,
        page: () => SignupScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.matrimonialHomeScreen,
        page: () => MatrimonialHomeScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.personalDetailsScreen,
        page: () => PersonalDetailsScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.careerScreen,
        page: () => CareerScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.educationScreen,
        page: () => EducationScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.prsonalityScreen,
        page: () => PersonalityLifestyleScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.photosScreen,
        page: () => PhotosScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.verificationScreen,
        page: () => VerificationScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.partnerProfileScreen,
        page: () => PartnerProfileScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.subscriptionScreen,
        page: () => SubscriptionScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.homeScreen,
        page: () => HomeScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.sellProductScreen,
        page: () => SellProductScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.ProductDetailScreen,
        page: () => ProductDetailsScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.becomeExpertScreen,
        page: () => BecomeExpertScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.addJobScreen,
        page: () => AddJobScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.kycControllerScreen,
        page: () => KycVerificationScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),

    GetPage(
        name: RouteName.salesManagerScreen,
        page: () => SalesManagerDashboardScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.salesManagerSignupScreen,
        page: () => SalesManagerSignupScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.myReferralScreen,
        page: () => MyReferralsScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.withdrawalHistoryScreen,
        page: () => Withdrawalhistory(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),

    GetPage(
        name: RouteName.receiveInterestScreen,
        page: () => ReceivedInterestScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.sentInterestScreen,
        page: () => SentInterestScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.myMatchesScreen,
        page: () => MyMatchesScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.appliedJobScreen,
        page: () => AppliedJobsScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.savedjobScreen,
        page: () => SavedJobsScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.bookedSessionScreen,
        page: () => AdviceSessionBookingScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.myProductListingScreen,
        page: () => MyProductListingScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.jobDetailScreenScreen,
        page: () => JobDetailsScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.allProfileScreen,
        page: () => Allmatchprofilescreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.notificaionScreen,
        page: () => NotificationScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.languageSelectionScreen,
        page: () => LanguageSelectionScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.helpLinesScreen,
        page: () => ServiceHelplineScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.expertListScreen,
        page: () => ExpertListScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),
    GetPage(
        name: RouteName.investmentScreen,
        page: () => InvestmentRequestScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.rightToLeft
    ),



      ];
}
