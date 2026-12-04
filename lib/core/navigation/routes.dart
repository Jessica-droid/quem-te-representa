abstract final class AppRoutes {
  static const representatives = '/representatives';
  static const favorites = '/favorites';
  static const expenses = 'expenses';
  static const representativeDetails = ':id';

  static String representativeDetailPath({required int id}) =>
      '$representatives/$id';

  static String expensesPath({required int id}) =>
      '$representatives/$id/$expenses';
}
