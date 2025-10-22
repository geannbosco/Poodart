class Pessoa {
  String nome;
  String endereco;
  String telefone;

  Pessoa(this.nome, this.endereco, this.telefone);
}

class Empregado extends Pessoa {
  int setor;
  double salarioBase;
  double imposto;

  Empregado(String nome, String endereco, String telefone, this.setor, this.salarioBase, this.imposto)
      : super(nome, endereco, telefone);

  double calcularSalario() => salarioBase - (salarioBase * imposto / 100);
}

void main() {
  var e = Empregado('Lucas', 'Rua Principal', '95555-1010', 5, 2500, 12);
  print('Empregado: ${e.nome}');
  print('Salário final: ${e.calcularSalario()}');
}
