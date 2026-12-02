
import 'dart:developer';

import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:jhamtani_app/Api/Apis/api_response.dart';
import 'package:jhamtani_app/Api/Repo/project_repo.dart';
import 'package:jhamtani_app/View/Utils/app_layout.dart';


class HqiStateCountController extends GetxController {

  ApiResponse _hqiStateCountResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get hqiStateCountResponse => _hqiStateCountResponse;

  bool isLoading = false;

  // HQI State-wise Count API
  Future<void> getHqiStateCount({
    required int projectId,
    required int towerId,
    int? userId,
  }) async {

    isLoading = true;
    _hqiStateCountResponse =
        ApiResponse.loading(message: 'Loading HQI state count...');

    update();

    try {
      Map<String, dynamic> body = {
        "project_id": projectId,
        "tower_id": towerId,
        // "user_id": userId ??
        //     int.parse(
        //       preferences.getString(SharedPreference.userId) ?? "0",
        //     ),
      };

      log('getHqiStateCount Request Body: $body');

      final response =
          await ProjectRepo().dashboardhomeinsptotalcountRepo(body: body);

      log('getHqiStateCount Response: ${response.toString()}');

      if (response.status == "SUCCESS") {

        _hqiStateCountResponse = ApiResponse.complete(response);

      } else {

        errorSnackBar(
          "Failed",
          response.message ?? "Something went wrong",
        );

        _hqiStateCountResponse = ApiResponse.error(
          message: response.message ?? "Error occurred",
        );
      }

      isLoading = false;
      update();

    } catch (e, stackTrace) {

      log('HQI State Count Error: $e');
      log('HQI State Count StackTrace: $stackTrace');

      isLoading = false;

      _hqiStateCountResponse = ApiResponse.error(
        message: e.toString(),
      );

      update();
    }

    update();
  }
}
