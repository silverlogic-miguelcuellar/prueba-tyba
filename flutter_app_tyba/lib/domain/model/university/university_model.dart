class UniversityModel {
  UniversityModel({
    required this.name,
    required this.country,
    required this.alphaTwoCode,
    required this.domains,
    required this.webPages,
    this.stateProvince,
    this.studentsCount = 0,
  });

  final String name;
  final String country;
  final String alphaTwoCode;
  final String? stateProvince;
  final List<String> domains;
  final List<String> webPages;
  final int studentsCount;

  factory UniversityModel.fromJson(Map<String, dynamic> json) {
    return UniversityModel(
      name: json['name'] as String,
      country: json['country'] as String,
      alphaTwoCode: json['alpha_two_code'] as String,
      stateProvince: json['state-province'] as String?,
      domains: List<String>.from(json['domains'] ?? const []),
      webPages: List<String>.from(json['web_pages'] ?? const []),
    );
  }

  UniversityModel copyWith({int? studentsCount}) {
    return UniversityModel(
      name: name,
      country: country,
      alphaTwoCode: alphaTwoCode,
      stateProvince: stateProvince,
      domains: domains,
      webPages: webPages,
      studentsCount: studentsCount ?? this.studentsCount,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'country': country,
      'alpha_two_code': alphaTwoCode,
      'state-province': stateProvince,
      'domains': domains,
      'web_pages': webPages,
    };
  }

  String get initials {
    // RegExp -> Uno o más espacios cuenta como 1
    final words = name.trim().split(RegExp(r'\s+'));
    if (words.isEmpty) return '';

    return words.take(2).map((w) => w.substring(0, 1)).join().toUpperCase();
  }

  String get webPagesAsString => webPages.join(', ');

  String get domainsAsString => domains.join(', ');
}
