
import 'dart:developer';

import 'package:get/get.dart';
import 'package:jhamtani_app/Api/Repo/project_repo.dart';
import 'package:jhamtani_app/Api/ResponseModel/HomeInspection/hqi_snag_analysis_res_model.dart';


class HqiSnagAnalysisController extends GetxController {

  bool isLoading = false;

  HqiSnagAnalysisResponse? hqiSnagAnalysisResponse;

  String errorMessage = '';

  Future<void> getHqiSnagAnalysis({
  //  required int flatSiteVisitId,
    required int flatId,
  }) async {
    try {
      isLoading = true;
      errorMessage = '';
      update();

      Map<String, dynamic> body = {
      //  "flat_site_visit_id": flatSiteVisitId,
        "flat_id": flatId,
      };

      log("HQI SNAG ANALYSIS REQUEST: $body");

      final response = await ProjectRepo().getHqiSnagAnalysisRepo(
        body: body,
      );

      if (response != null &&
          response.status == 'SUCCESS') {

        hqiSnagAnalysisResponse = response;

        log("HQI SNAG ANALYSIS SUCCESS");
        log("Total Snags: ${response.totalSnags}");
        log("Total Desnags: ${response.totalDesnags}");
        log("Pending Snags: ${response.pendingSnags}");
        log("Closure Rate: ${response.closureRate}");

      } else {
        hqiSnagAnalysisResponse = null;
        errorMessage = response?.message ?? 'Unable to fetch snag analysis';
      }

    } catch (e, stackTrace) {
      log("HQI SNAG ANALYSIS ERROR: $e");
      log("STACK TRACE: $stackTrace");

      hqiSnagAnalysisResponse = null;
      errorMessage = e.toString();

    } finally {
      isLoading = false;
      update();
    }
  }

  // CLEAR DATA
  void clearSnagAnalysis() {
    hqiSnagAnalysisResponse = null;
    errorMessage = '';
    update();
  }
}
