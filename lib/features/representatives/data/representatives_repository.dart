import 'package:quem_te_representa/features/representatives/data/representatives_api.dart';
import 'package:quem_te_representa/features/representatives/models/representative.dart';

abstract interface class RepresentativesRepository {
  Future<List<Representative>> getRepresentatives();
}

class RepresentativesRepositoryImpl implements RepresentativesRepository {
  RepresentativesRepositoryImpl(this._api);

  final RepresentativesApi _api;

  @override
  Future<List<Representative>> getRepresentatives() =>
      _api.fetchRepresentatives();
}
