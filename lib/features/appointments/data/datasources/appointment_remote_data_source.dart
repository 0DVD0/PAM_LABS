import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/appointment_model.dart';

abstract interface class AppointmentRemoteDataSource {
  Future<AppointmentModel> createAppointment(AppointmentModel appointment);
}

class AppointmentRemoteDataSourceImpl implements AppointmentRemoteDataSource {
  const AppointmentRemoteDataSourceImpl(this._apiClient);
  final ApiClient _apiClient;

  @override
  Future<AppointmentModel> createAppointment(
    AppointmentModel appointment,
  ) async {
    final json = await _apiClient.post(
      ApiConstants.posts,
      appointment.toJson(),
    );
    if (json is! Map<String, dynamic>) throw const ParsingException();
    try {
      return AppointmentModel.fromJson(json);
    } on TypeError {
      throw const ParsingException();
    }
  }
}
