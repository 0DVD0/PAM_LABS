import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/doctor_model.dart';

abstract interface class DoctorRemoteDataSource {
  Future<List<DoctorModel>> getDoctors();
  Future<DoctorModel> getDoctorById(int id);
}

class DoctorRemoteDataSourceImpl implements DoctorRemoteDataSource {
  const DoctorRemoteDataSourceImpl(this._apiClient);
  final ApiClient _apiClient;

  @override
  Future<List<DoctorModel>> getDoctors() async {
    final json = await _apiClient.get(ApiConstants.users);
    if (json is! List) throw const ParsingException();
    try {
      return json
          .map((item) => DoctorModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on TypeError {
      throw const ParsingException();
    }
  }

  @override
  Future<DoctorModel> getDoctorById(int id) async {
    final json = await _apiClient.get('${ApiConstants.users}/$id');
    if (json is! Map<String, dynamic> || json.isEmpty) {
      throw const ParsingException('Doctorul nu a fost găsit.');
    }
    try {
      return DoctorModel.fromJson(json);
    } on TypeError {
      throw const ParsingException();
    }
  }
}
