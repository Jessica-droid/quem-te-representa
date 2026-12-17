import 'dart:async';

import 'package:quem_te_representa/features/representatives/data/representatives_repository.dart';
import 'package:quem_te_representa/features/representatives/models/representative.dart';

class FakeRepresentativesRepository implements RepresentativesRepository {
  List<Representative> result = [];
  Completer<List<Representative>>? resultCompleter;
  Exception? error;

  @override
  Future<List<Representative>> getRepresentatives() async {
    if (error != null) throw error!;
    if (resultCompleter != null) return resultCompleter!.future;
    return result;
  }
}
