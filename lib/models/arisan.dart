class Arisan {
  final int id;
  final String nama;
  final String owner;
  final int nominal;
  final String tanggalBayar; // udah String, biar bisa 30-12-2026
  final String caraBayar;
  final bool isDone;

  Arisan({
    required this.id,
    required this.nama,
    required this.owner,
    required this.nominal,
    required this.tanggalBayar,
    required this.caraBayar,
    required this.isDone,
  });

  Arisan copyWith({
    int? id,
    String? nama,
    String? owner,
    int? nominal,
    String? tanggalBayar,
    String? caraBayar,
    bool? isDone,
  }) {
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
}