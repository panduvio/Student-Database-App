class SiswaEntity {
  late int nis;
  late String nama;
  late String alamat;
  late bool lulus;

  SiswaEntity({
    required this.nis,
    required this.nama,
    required this.alamat,
    this.lulus = false,
  });

  Map<String, dynamic> toMap() {
    return {'nis': nis, 'nama': nama, 'alamat': alamat, 'lulus': lulus ? 1 : 0};
  }

  SiswaEntity.fromMap(Map<String, dynamic> map) {
    nis = map['nis'];
    nama = map['nama'];
    alamat = map['alamat'];
    lulus = map['lulus'] == 1;
  }
}
