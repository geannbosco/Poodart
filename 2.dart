class Pessoa {
  String nome;
  String endereco;
  String telefone;

  Pessoa(this.nome, this.endereco, this.telefone);
}

class Fornecedor extends Pessoa {
  double credito;
  double divida;

  Fornecedor(String nome, String endereco, String telefone, this.credito, this.divida)
      : super(nome, endereco, telefone);

  double obterSaldo() => credito - divida;
}

void main() {
  var f = Fornecedor('Pedro', 'Rua Lago Azul', '98888-1000', 3000, 500);
  print('Fornecedor: ${f.nome}');
  print('Saldo disponível: ${f.obterSaldo()}');
}
