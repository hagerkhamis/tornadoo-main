import 'package:gyms/features/app_home/data/dat_source/finger_print/_remote_data_source/all_services_remote_data_source.dart';

import '../../domain/repository/finger_print_repo.dart';

class FingerPrintRepoImpl extends FingerPrintRepository {
  final AllServicesRemoteDataSource allServicesRemoteDataSource;


  FingerPrintRepoImpl(
    this.allServicesRemoteDataSource);
  

  @override
  Future<AllServicesResponse> fetchAllServices() async {
    var services = await allServicesRemoteDataSource.fetchAllServices();

    return services;
  }
  
  @override
  Future<AllAdsResponse> fetchAllAds() async{
    return await allServicesRemoteDataSource.fetchAllAds();
    
  }

  
}
