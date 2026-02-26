import 'package:get/get.dart';
import '../models/profile.dart';
import 'app_controller.dart';

class SwipeController extends GetxController {

  final AppController appController = Get.find();

  void like(Profile profile) {
    appController.likeProfile(profile);
  }

  void dislike(Profile profile) {
    appController.dislikeProfile(profile);
  }
}