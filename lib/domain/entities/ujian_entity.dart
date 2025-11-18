class UjianEntity {
  final int idUjian;
  final String namaUjian;
  final int idMapel;
  final DateTime tanggal;

  UjianEntity({
    required this.idUjian,
    required this.namaUjian,
    required this.idMapel,
    required this.tanggal,
  });
}

List<UjianEntity> ujianList = [];
