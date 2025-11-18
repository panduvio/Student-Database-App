import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_database_app/domain/entities/mapel_entity.dart';
import 'package:student_database_app/domain/entities/peserta_entity.dart';
import 'package:student_database_app/domain/entities/siswa_entity.dart';
import 'package:student_database_app/domain/entities/ujian_entity.dart';

class EntityProvider with ChangeNotifier {
  List<MapelEntity> _mapelList = [
    MapelEntity(idMapel: 801, namaMapel: "Matematika"),
    MapelEntity(idMapel: 802, namaMapel: "Bahasa Inggris"),
    MapelEntity(idMapel: 803, namaMapel: "IPS"),
  ];
  List<UjianEntity> _ujianList = [
    UjianEntity(
      idUjian: 2,
      namaUjian: "UAS Bahasa Inggris",
      idMapel: 802,
      tanggal: DateTime(2025, 12, 8),
    ),
    UjianEntity(
      idUjian: 3,
      namaUjian: "UAS Matematika",
      idMapel: 801,
      tanggal: DateTime(2025, 12, 9),
    ),
  ];
  List<PesertaEntity> _pesertaList = [];

  List<MapelEntity> get mapelList => _mapelList;
  List<UjianEntity> get ujianList => _ujianList;
  List<PesertaEntity> get pesertaList => _pesertaList;

  void setPeserta(List<SiswaEntity> siswaList) async {
    for (int i = 0; i < siswaList.length; i++) {
      for (int j = 0; j < _ujianList.length; j++)
        pesertaList.add(
          PesertaEntity(
            idUjian: _ujianList[j].idUjian,
            idPeserta: siswaList[i].nis,
            lulus: Random().nextBool(),
          ),
        );
    }
    notifyListeners();
  }

  void addUjian(String namaUjian, int idMapel, DateTime tanggal) {
    _ujianList.add(
      UjianEntity(
        idUjian: _ujianList.length + 1,
        namaUjian: namaUjian,
        idMapel: idMapel,
        tanggal: tanggal,
      ),
    );
    notifyListeners();
  }
}
