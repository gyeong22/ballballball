enum CompanionCategory {
  move,
  watch,
  buy;

  String toApiString() {
    return name.toUpperCase();
  }


  static CompanionCategory fromApiString(String value) {
    switch (value.toUpperCase()) {
      case 'MOVE':
        return CompanionCategory.move;
      case 'WATCH':
        return CompanionCategory.watch;
      case 'BUY':
        return CompanionCategory.buy;
      default:
        throw ArgumentError('Unknown CompanionCategory: $value');
    }
  }

  String get displayName {
    switch (this){
      case CompanionCategory.move:
        return '같이가요';

      case CompanionCategory.watch:
        return '같이봐요';

      case CompanionCategory.buy:
        return '같이사요';
    }
  }

}