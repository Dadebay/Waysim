import '../../../../core/utils/result.dart';
import '../entities/esim.dart';

abstract interface class EsimRepository {
  Future<Result<List<Esim>>> list();

  /// The eSIMs last saved on the phone, without any network call.
  Future<List<Esim>> cached();

  Future<Result<Esim>> get(String id);
  Future<Result<Esim>> refresh(String id);

  Future<Result<Esim>> bindToDevice(String id, {required String deviceName});
}
