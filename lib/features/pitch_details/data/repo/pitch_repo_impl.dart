import 'package:injectable/injectable.dart';
import 'package:malaeb/core/error/api_exception.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/pitch_details/data/data_sources/remote/api_pitch_remote_data_source.dart';
import 'package:malaeb/features/pitch_details/domain/entities/booking_entity.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_entity.dart';
import 'package:malaeb/features/pitch_details/domain/repo/pitch_repo.dart';

@LazySingleton(as: PitchRepo)
class PitchRepoImpl implements PitchRepo {
  PitchRepoImpl({required this._apiPitchRemoteDataSource});

  final ApiPitchRemoteDataSource _apiPitchRemoteDataSource;

  @override
  Future<Result<PitchEntity>> getPitch(String pitchId) async {
    try {
      final pitch = await _apiPitchRemoteDataSource.getPitch(pitchId);
      return Success(data: pitch.toEntity());
    } on ApiException catch (error) {
      return Failure(
        errorMessage: error.message,
        statusCode: error.statusCode,
      );
    } catch (error) {
      return Failure(errorMessage: error.toString());
    }
  }

  @override
  Future<Result<BookingEntity>> bookPitch({required String pitchId, required String date, required String slotTime, String paymentMethod = "cash"}) async {
    try{
      final booking = await _apiPitchRemoteDataSource.bookPitch(pitchId: pitchId, date: date, slotTime: slotTime, paymentMethod: paymentMethod);
      return Success(data: booking.toEntity());
    } on ApiException catch (error) {
      return Failure(
        errorMessage: error.message,
        statusCode: error.statusCode,
      );
    } catch (error) {
      return Failure(errorMessage: error.toString());
    }
  }
}
