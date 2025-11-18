import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import 'package:provider/provider.dart';
import 'package:student_database_app/constant/app_color.dart';
import 'package:student_database_app/domain/entities/siswa_entity.dart';
import 'package:student_database_app/presentation/providers/bloc/siswa_bloc.dart';
import 'package:student_database_app/presentation/providers/entity_provider.dart';
import 'package:student_database_app/presentation/screens/admin_main_screen.dart';

class PostSiswaScreen extends StatefulWidget {
  const PostSiswaScreen({super.key});

  @override
  State<PostSiswaScreen> createState() => _PostSiswaScreenState();
}

class _PostSiswaScreenState extends State<PostSiswaScreen> {
  TextEditingController nisController = TextEditingController();
  TextEditingController namaController = TextEditingController();
  TextEditingController alamatController = TextEditingController();
  TextEditingController namaUjianController = TextEditingController();
  TextEditingController idMapelController = TextEditingController();
  DateTime? selectedDate;

  Future<void> pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2025),
      lastDate: DateTime(2026),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Post Siswa'),
        centerTitle: true,
        backgroundColor: AppColor.primaryColor,
        leading: InkWell(
          onTap: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => AdminMainScreen()),
          ),
          child: HeroIcon(HeroIcons.home),
        ),
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(30),
          height: double.maxFinite,
          width: double.maxFinite,
          color: AppColor.secondaryColor,
          child: Column(
            children: [
              Container(
                height: 70,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: nisController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    label: Text('NIS'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: AppColor.primaryColor),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                height: 70,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: namaController,
                  decoration: InputDecoration(
                    label: Text('Nama Siswa'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: AppColor.primaryColor),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                height: 70,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: alamatController,
                  decoration: InputDecoration(
                    label: Text('Alamat Siswa'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: AppColor.primaryColor),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              InkWell(
                onTap: () {
                  final siswa = SiswaEntity(
                    nis: int.parse(nisController.text),
                    nama: namaController.text,
                    alamat: alamatController.text,
                  );
                  print(siswa.toMap());
                  context.read<SiswaBloc>().add(AddSiswa(siswa: siswa));
                },
                child: Container(
                  alignment: Alignment.center,
                  height: 80,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppColor.primaryColor,
                  ),
                  child: Text('Post Siswa'),
                ),
              ),
              SizedBox(height: 20),
              Container(
                height: 70,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: namaUjianController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    label: Text('Nama Ujian'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: AppColor.primaryColor),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                height: 70,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: idMapelController,
                  decoration: InputDecoration(
                    label: Text('ID Mapel'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: AppColor.primaryColor),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              InkWell(
                onTap: () {
                  pickDate(context);
                },
                child: Container(
                  height: 70,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('Pick A Date'),
                ),
              ),
              SizedBox(height: 10),
              InkWell(
                onTap: () {
                  context.read<EntityProvider>().addUjian(
                    namaUjianController.text,
                    int.parse(idMapelController.text),
                    selectedDate!,
                  );
                },
                child: Container(
                  alignment: Alignment.center,
                  height: 80,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppColor.primaryColor,
                  ),
                  child: Text('Post Ujian'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
