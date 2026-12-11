class Arisan {
  final int? id;
  final String nama;
  final String owner;
  final int nominal;
  final int tanggalBayar;
  final String caraBayar;
  final bool isDone;
  Arisan({this.id, required this.nama, required this.owner, required this.nominal, required this.tanggalBayar, required this.caraBayar, this.isDone = false});
  Map<String, dynamic> toJson() => {'id': id, 'nama': nama, 'owner': owner, 'nominal': nominal, 'tanggalBayar': tanggalBayar, 'caraBayar': caraBayar, 'isDone': isDone ? 1 : 0};
  factory Arisan.fromJson(Map<String, dynamic> json) => Arisan(id: json['id'], nama: json['nama'], owner: json['owner'], nominal: json['nominal'], tanggalBayar: json['tanggalBayar'], caraBayar: json['caraBayar'], isDone: (json['isDone'] ?? 0) == 1);
  Arisan copyWith({bool? isDone, String? nama, String? owner, int? nominal, int? tanggalBayar, String? caraBayar}) {
    return Arisan(id: id, nama: nama ?? this.nama, owner: owner ?? this.owner, nominal: nominal ?? this.nominal, tanggalBayar: tanggalBayar ?? this.tanggalBayar, caraBayar: caraBayar ?? this.caraBayar, isDone: isDone ?? this.isDone);
  }
}