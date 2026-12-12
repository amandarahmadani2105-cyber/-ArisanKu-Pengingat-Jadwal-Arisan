class Arisan {
  final int? id;
  final String nama;
  final String owner;
  final int nominal;
  final String tanggalBayar;
  final String caraBayar;
  final bool isDone;

  Arisan({
    this.id,
    required this.nama,
    required this.owner,
    required this.nominal,
    required this.tanggalBayar,
    required this.caraBayar,
    this.isDone = false,
  });

  Arisan copyWith({int? id, String? nama, String? owner, int? nominal, String? tanggalBayar, String? caraBayar, bool? isDone}) {
    return Arisan(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      owner: owner ?? this.owner,
      nominal: nominal ?? this.nominal,
      tanggalBayar: tanggalBayar ?? this.tanggalBayar,
      caraBayar: caraBayar ?? this.caraBayar,
      isDone: isDone ?? this.isDone,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'nama': nama, 'owner': owner, 'nominal': nominal, 'tanggalBayar': tanggalBayar, 'caraBayar': caraBayar, 'isDone': isDone};
  }

  factory Arisan.fromJson(Map<String, dynamic> json) {
    return Arisan(
      id: json['id'],
      nama: json['nama'] ?? '',
      owner: json['owner'] ?? '',
      nominal: json['nominal'] ?? 0,
      tanggalBayar: json['tanggalBayar'] ?? '',
      caraBayar: json['caraBayar'] ?? 'Transfer',
      isDone: json['isDone'] ?? false,
    );
  }
}