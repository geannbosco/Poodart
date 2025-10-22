class Empregado {
  String nome;
  String endereco;
  String telefone;
  int setor;
  double salarioBase;
  double imposto;

  Empregado(this.nome, this.endereco, this.telefone, this.setor, this.salarioBase, this.imposto);

  double calcularSalario() => salarioBase - (salarioBase * imposto / 100);
}

class Operario extends Empregado {
  double producao;
  double comissao;

  Operario(String nome, String endereco, String telefone, int setor,
      double salarioBase, double imposto, this.producao, this.comissao)
      : super(nome, endereco, telefone, setor, salarioBase, imposto);

  @override
  double calcularSalario() {
    return super.calcularSalario() + (producao * comissao / 100);
  }
}

void main() {
  var op = Operario('Henrique', 'Rua da Paz', '98888-5656', 2, 1800, 5, 7000, 8);
  print('Operário: ${op.nome}');
  print('Salário com comissão: ${op.calcularSalario()}');
}
