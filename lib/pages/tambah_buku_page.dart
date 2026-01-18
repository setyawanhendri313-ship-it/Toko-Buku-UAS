import 'package:flutter/material.dart';
import '../services/api_service.dart';

class TambahBukuPage extends StatefulWidget {
  @override
  _TambahBukuPageState createState() => _TambahBukuPageState();
}

class _TambahBukuPageState extends State<TambahBukuPage> {
  final idCtrl = TextEditingController();
  final judulCtrl = TextEditingController();
  final pengCtrl = TextEditingController();
  final penerbitCtrl = TextEditingController();

  void save() async {
    if (idCtrl.text.isEmpty ||
        judulCtrl.text.isEmpty ||
        pengCtrl.text.isEmpty ||
        penerbitCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Harap isi semua field!"),
          backgroundColor: Colors.blueGrey,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final res = await ApiService.tambahBuku(
      idCtrl.text,
      judulCtrl.text,
      pengCtrl.text,
      penerbitCtrl.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Buku berhasil ditambahkan"),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text("Tambah Buku"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade300, Colors.orange.shade600],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Card(
              elevation: 10,
              margin: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Form Tambah Buku",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),

                    // ID Buku
                    TextField(
                      controller: idCtrl,
                      decoration: InputDecoration(
                        labelText: "ID Buku",
                        prefixIcon: Icon(Icons.tag),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    SizedBox(height: 15),

                    // Judul
                    TextField(
                      controller: judulCtrl,
                      decoration: InputDecoration(
                        labelText: "Judul",
                        prefixIcon: Icon(Icons.book),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    SizedBox(height: 15),

                    // Pengarang
                    TextField(
                      controller: pengCtrl,
                      decoration: InputDecoration(
                        labelText: "Pengarang",
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    SizedBox(height: 15),

                    // Penerbit
                    TextField(
                      controller: penerbitCtrl,
                      decoration: InputDecoration(
                        labelText: "Penerbit",
                        prefixIcon: Icon(Icons.apartment),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    SizedBox(height: 25),

                    // Tombol Simpan
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: save,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          "Simpan",
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
