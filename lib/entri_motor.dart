import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'globals.dart';
import 'motor.dart';

class EntriMotor extends StatefulWidget {
  final Motor? data;
  const EntriMotor({super.key, this.data});

  @override
  State<EntriMotor> createState() => _EntriMotorState();
}

class _EntriMotorState extends State<EntriMotor> {
  final formKey = GlobalKey<FormState>();
  final idC = TextEditingController();
  final varianC = TextEditingController();
  final hargaC = TextEditingController();
  final stokC = TextEditingController();
  final fotoC = TextEditingController();

  final List<String> fotoList = [
    "aerox.png",
    "fazzio.png",
    "filano.png",
    "fino.png",
    "gear_ultima.png",
    "lexi.png",
    "mio.png",
    "nmax.png",
    "R15.png",
    "vega_force.png",
  ];

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      idC.text = widget.data!.id;
      varianC.text = widget.data!.varian;
      hargaC.text = widget.data!.harga.toString();
      stokC.text = widget.data!.stok.toString();
      fotoC.text = widget.data!.foto;
    } else {
      generateIdMotor();
    }
  }

  Future<void> generateIdMotor() async {
    try {
      final res = await http.get(Uri.parse("$baseUrl?op=list"));
      if (res.statusCode == 200) {
        final List json = jsonDecode(res.body);
        final nextNumber = json.length + 1;
        final formatted = nextNumber.toString().padLeft(3, '0');
        idC.text = "Y$formatted";
      }
    } catch (e) {
      print("Gagal generate ID: $e");
      idC.text = "Y999";
    }
  }

  Future<void> simpan() async {
    final body = {
      'kode_seri': idC.text,
      'varian': varianC.text,
      'harga': hargaC.text,
      'stok': stokC.text,
      'foto': fotoC.text,
    };
    final op = widget.data == null ? 'insert' : 'update';
    print("Kirim ke PHP: $body");

    try {
      final res = await http.post(Uri.parse("$baseUrl?op=$op"), body: body);
      print("Respons dari PHP: ${res.body}");
      Navigator.pop(context);
    } catch (e) {
      print("Gagal kirim data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(23, 48, 145, 1),
        title: Text(widget.data == null ? "Tambah Motor" : "Edit Motor"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: idC,
                decoration: const InputDecoration(labelText: "Kode Seri"),
                readOnly: true,
              ),
              TextFormField(
                controller: varianC,
                decoration: const InputDecoration(labelText: "Varian Motor"),
                validator: (val) =>
                    val == null || val.isEmpty ? "Varian Motor wajib diisi" : null,
              ),
              TextFormField(
                controller: hargaC,
                decoration: const InputDecoration(labelText: "Harga"),
                validator: (val) =>
                    val == null || val.isEmpty ? "Harga wajib diisi" : null,
              ),
              TextFormField(
                controller: stokC,
                decoration: const InputDecoration(labelText: "Stok"),
                keyboardType: TextInputType.number,
                validator: (val) =>
                    val == null || val.isEmpty ? "Stok wajib diisi" : null,
              ),
              DropdownButtonFormField<String>(
                value: fotoC.text.isNotEmpty ? fotoC.text : null,
                items: fotoList
                    .map((f) =>
                        DropdownMenuItem(value: f, child: Text(f)))
                    .toList(),
                onChanged: (val) => setState(() => fotoC.text = val ?? ''),
                decoration:
                    const InputDecoration(labelText: "Pilih Foto Motor"),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                label: const Text("Simpan"),
                style:
                    ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 59, 74, 142)),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    simpan();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}