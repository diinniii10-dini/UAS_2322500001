class Motor {
  String id;
  String varian;  
  int harga;
  int stok;
  String foto;

  Motor({
    required this.id,
    required this.varian,
    required this.harga,
    required this.stok,
    required this.foto,
  });

  factory Motor.fromJson(Map<String, dynamic> json) => Motor(
    id: json['kode_seri'] ?? '',
    varian: json['varian'] ?? '',   
    harga: int.tryParse(json['harga'].toString()) ?? 0,
    stok: int.tryParse(json['stok'].toString()) ?? 0,
    foto: json['foto'] ?? '',
  );

  Map<String, String> toForm() => {
    'kode_seri': id,
    'varian': varian,
    'harga': harga.toString(),
    'stok': stok.toString(),
    'foto': foto,
  };
}