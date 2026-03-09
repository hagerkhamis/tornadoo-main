import 'package:gyms/features/app_home/data/dat_source/finger_print/_remote_data_source/all_services_remote_data_source.dart';


abstract class FingerPrintRepository {

  Future<AllServicesResponse> fetchAllServices();

  Future<AllAdsResponse> fetchAllAds();
}
