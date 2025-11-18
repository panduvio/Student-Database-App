import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heroicons/heroicons.dart';
import 'package:student_database_app/constant/app_color.dart';
import 'package:student_database_app/domain/entities/mapel_entity.dart';
import 'package:student_database_app/domain/entities/siswa_entity.dart';
import 'package:student_database_app/domain/entities/ujian_entity.dart';
import 'package:student_database_app/presentation/providers/bloc/siswa_bloc.dart';
import 'package:student_database_app/presentation/providers/entity_provider.dart';
import 'package:student_database_app/presentation/screens/post_siswa_screen.dart';

class AdminMainScreen extends StatefulWidget {
  const AdminMainScreen({super.key});

  @override
  State<AdminMainScreen> createState() => _AdminMainScreenState();
}

class _AdminMainScreenState extends State<AdminMainScreen> {
  List<SiswaEntity> siswaList = [];
  List<UjianEntity> ujianList = [];
  List<MapelEntity> mapelList = [];

  @override
  void initState() {
    context.read<SiswaBloc>().add(GetAllSiswa());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Admin Main Screen'),
        centerTitle: true,
        backgroundColor: AppColor.primaryColor,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => PostSiswaScreen()),
          );
        },
        backgroundColor: AppColor.primaryColor,
        child: HeroIcon(HeroIcons.plus),
      ),
      body: Center(
        child: BlocConsumer<SiswaBloc, SiswaState>(
          listener: (context, state) {
            if (state is GetSuccessState) {
              setState(() {
                siswaList = state.siswaList;
                ujianList.addAll(context.read<EntityProvider>().ujianList);
                mapelList.addAll(context.read<EntityProvider>().mapelList);
                context.read<EntityProvider>().setPeserta(siswaList);
              });
            }
          },
          builder: (context, siswaState) {
            return Container(
              padding: EdgeInsets.all(30),
              height: double.maxFinite,
              width: double.maxFinite,
              color: AppColor.secondaryColor,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Text(
                      'Jadwal Ujian Akhir Semester',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      height: 50,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color.fromARGB(255, 33, 205, 243),
                        ),
                      ),
                    ),
                    siswaList.isEmpty
                        ? Text('Tidak Ada Data Siswa')
                        : Column(
                            children: List.generate(ujianList.length, (index) {
                              return Container(
                                margin: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                clipBehavior: Clip.hardEdge,
                                child: ExpansionTile(
                                  collapsedBackgroundColor: Colors.white,
                                  backgroundColor: Colors.white,
                                  title: Text(ujianList[index].namaUjian),
                                  children: [
                                    Table(
                                      children: [
                                        TableRow(
                                          children: [
                                            Text('Nama Mapel:'),
                                            Text(
                                              mapelList
                                                  .firstWhere(
                                                    (m) =>
                                                        m.idMapel ==
                                                        ujianList[index]
                                                            .idMapel,
                                                    orElse: () => MapelEntity(
                                                      idMapel: 0,
                                                      namaMapel: "Unknown",
                                                    ),
                                                  )
                                                  .namaMapel,
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Text('Tanggal:'),
                                            Text(
                                              ujianList[index].tanggal
                                                  .toString(),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Text('Jumlah Peserta:'),
                                            Text(siswaList.length.toString()),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ),
                    SizedBox(height: 30),
                    GestureDetector(
                      onTap: () {
                        List soal2 = [1, 3, 2, 9, 5, -11, -13, 10];

                        int cek = 0;
                        List tampung = [];
                        for (int i = 0; i < soal2.length; i++) {
                          cek = soal2[i];
                          for (int j = i + 1; j < soal2.length; j++) {
                            if (cek > soal2[j]) {
                              cek = soal2[j];
                            }
                          }
                          tampung.add(cek);
                        }

                        // Tampilkan terbesar dan terkecil positif
                        // soal2.sort();
                        // List tampung = [];
                        // for (int i = 0; i < soal2.length; i++) {
                        //   if (soal2[i] >= 0) {
                        //     tampung.add(soal2[i]);
                        //   }
                        // }
                        // print('soal baru: ${tampung.toSet()}');
                        // // print('soal 2: ${soal2.toSet()}');
                        // tampung.sort((a, b) => b.compareTo(a));
                        // soal2.sort((a, b) => b.compareTo(a));
                        print('soal baru: ${tampung.toSet()}');
                        // print('soal 2: ${soal2.toSet()}');

                        // final soal3a = soal2.first;
                        // print('soal 3: ${soal3a}');
                        // final soal3b = soal2.last;
                        // print('soal 3: ${soal3b}');
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 40,
                        width: double.maxFinite,
                        color: AppColor.primaryColor,
                        child: Text('Soal Kedua'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
