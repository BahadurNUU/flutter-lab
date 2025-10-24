class CurrencyRate {
  final int id;
  final String code;
  final String ccyNmRu;
  final String ccyNmUz;
  final String ccyNmUzc;
  final String ccyNmEn;
  final String nominal;
  final String rate;
  final String diff;
  final String date;

  CurrencyRate({
    required this.id,
    required this.code,
    required this.ccyNmRu,
    required this.ccyNmUz,
    required this.ccyNmUzc,
    required this.ccyNmEn,
    required this.nominal,
    required this.rate,
    required this.diff,
    required this.date,
  });

  factory CurrencyRate.fromJson(Map<String, dynamic> json) {
    return CurrencyRate(
      id: json['id'] ?? 0,
      code: json['Code'] ?? '',
      ccyNmRu: json['CcyNm_RU'] ?? '',
      ccyNmUz: json['CcyNm_UZ'] ?? '',
      ccyNmUzc: json['CcyNm_UZC'] ?? '',
      ccyNmEn: json['CcyNm_EN'] ?? '',
      nominal: json['Nominal'] ?? '',
      rate: json['Rate'] ?? '',
      diff: json['Diff'] ?? '',
      date: json['Date'] ?? '',
    );
  }
}