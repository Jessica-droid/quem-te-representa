class Representative {
  final int id;
  final String name;
  final String partyAcronym;
  final String state;
  final String photoUrl;
  final String? email;

  Representative({
    required this.id,
    required this.name,
    required this.partyAcronym,
    required this.state,
    required this.photoUrl,
    this.email,
  });

  factory Representative.fromJson(Map<String, dynamic> json) {
    return Representative(
      id: json['id'] as int,
      name: json['nome'] as String,
      partyAcronym: json['siglaPartido'] as String,
      state: json['siglaUf'] as String,
      photoUrl: json['urlFoto'] as String,
      email: json['email'] as String?,
    );
  }

  Representative copy({
    String? name,
    String? partyAcronym,
    String? state,
    String? photoUrl,
    String? email,
  }) {
    return Representative(
      id: id,
      name: name ?? this.name,
      partyAcronym: partyAcronym ?? this.partyAcronym,
      state: state ?? this.state,
      photoUrl: photoUrl ?? this.photoUrl,
      email: email ?? this.email,
    );
  }
}
