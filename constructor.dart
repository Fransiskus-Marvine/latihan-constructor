void main(List<String> args) {
  // ignore: unused_local_variable
  var baju1 = Pakaian(jenis: 'Celana', warna: 'Biru'); // Ctrl + Space Kalau Pakai No.3/4
  baju1.cetak();
}

class Pakaian {
  String? jenis;
  String? warna;

  //1. Positional Indirect Argument
  // Pakaian(String inputjenis, String inputwarna) {
  //   this.jenis = inputjenis;
  //   this.warna = inputwarna;

  //2. Positional Direct Argument
  // Pakaian(this.jenis, this.warna);

  //3. Indirect Named Argument
  // Pakaian({String? inputjenis, String? inputwarna}) {
  //   this.jenis = inputjenis;
  //   this.warna = inputwarna;

  //4. Direct Named Argument
  Pakaian({this.jenis, this.warna});

  cetak(){
    print('Pakaian ini adalah $jenis');
    print('$jenis ini berwarna $warna');
  }
}