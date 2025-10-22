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

class Administrador extends Empregado {
  double ajudaCusto;

  Administrador(String nome, String endereco, String telefone, int setor,
      double salarioBase, double imposto, this.ajudaCusto)
      : super(nome, endereco, telefone, setor, salarioBase, imposto);

  @override
  double calcularSalario() => super.calcularSalario() + ajudaCusto;
}

void main() {
  var adm = Administrador('Sofia', 'Av. Brasil', '97777-2222', 1, 4500, 8, 700);
  print('Administrador: ${adm.nome}');
  print('Salário total: ${adm.calcularSalario()}');
}
