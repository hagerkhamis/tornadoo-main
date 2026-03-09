import 'package:gyms/features/app_home/data/dat_source/finger_print/_remote_data_source/all_services_remote_data_source.dart';
import 'package:gyms/features/app_home/domain/entities/ads.dart';

import '../repository/finger_print_repo.dart';

abstract class UseCase<type> {

  Future<AllServicesResponse> fetchAllServices();

  Future<AllAdsResponse> fetchAllAds();
}

class FingerPrintUseCase extends UseCase<AdsEntity> {
  final FingerPrintRepository fingerPrintRepository;
  FingerPrintUseCase(this.fingerPrintRepository);


  @override
  Future<AllServicesResponse> fetchAllServices() async {
    return await fingerPrintRepository.fetchAllServices();
  }
  
  @override
  Future<AllAdsResponse> fetchAllAds() async {
    return await fingerPrintRepository.fetchAllAds();
  }
}
