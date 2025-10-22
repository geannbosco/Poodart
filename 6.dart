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

class Vendedor extends Empregado {
  double vendas;
  double comissao;

  Vendedor(String nome, String endereco, String telefone, int setor,
      double salarioBase, double imposto, this.vendas, this.comissao)
      : super(nome, endereco, telefone, setor, salarioBase, imposto);

  @override
  double calcularSalario() {
    return super.calcularSalario() + (vendas * comissao / 100);
  }
}

void main() {
  var v = Vendedor('Tiago', 'Rua Verde', '93333-9090', 8, 2300, 9, 15000, 6);
  print('Vendedor: ${v.nome}');
  print('Salário total: ${v.calcularSalario()}');
}
