import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/buku.dart';

class UpdateBukuPage extends StatefulWidget {
  final Buku buku;

  UpdateBukuPage({required this.buku});

  @override
  _UpdateBukuPageState createState() => _UpdateBukuPageState();
}

class _UpdateBukuPageState extends State<UpdateBukuPage> {
  late TextEditingController judulCtrl;
  late TextEditingController pengarangCtrl;
  late TextEditingController penerbitCtrl;

  @override
  void initState() {
    super.initState();
    judulCtrl = TextEditingController(text: widget.buku.judul);
    pengarangCtrl = TextEditingController(text: widget.buku.pengarang);
    penerbitCtrl = TextEditingController(text: widget.buku.penerbit);
  }

  void update() async {
    if (judulCtrl.text.isEmpty ||
        pengarangCtrl.text.isEmpty ||
        penerbitCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Harap isi semua field!"),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final response = await ApiService.updateBuku(
      widget.buku.idbuku,
      judulCtrl.text,
      pengarangCtrl.text,
      penerbitCtrl.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Perubahan berhasil disimpan"),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text("Edit Buku"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade300, Colors.blue.shade600],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Card(
              elevation: 12,
              margin: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              child: Padding(
                padding: EdgeInsets.all(25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Edit Data Buku",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),

                    // Judul
                    TextField(
                      controller: judulCtrl,
                      decoration: InputDecoration(
                        labelText: "Judul",
                        prefixIcon: Icon(Icons.book),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),

                    // Pengarang
                    TextField(
                      controller: pengarangCtrl,
                      decoration: InputDecoration(
                        labelText: "Pengarang",
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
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
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: update,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          "Simpan Perubahan",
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
