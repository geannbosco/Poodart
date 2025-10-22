class Animal {
  String nome;
  Animal(this.nome);

  void emitirSom() {
    print('$nome fez um som.');
  }
}

class Cachorro extends Animal {
  Cachorro(String nome) : super(nome);
  @override
  void emitirSom() => print('$nome: Au au!');
}

class Cavalo extends Animal {
  Cavalo(String nome) : super(nome);
  @override
  void emitirSom() => print('$nome: Irrrí!');
}

class Gato extends Animal {
  Gato(String nome) : super(nome);
  @override
  void emitirSom() => print('$nome: Miau!');
}

void main() {
  List<Animal> lista = [
    Cachorro('Thor'),
    Cavalo('Pé de Pano'),
    Gato('Lili')
  ];

  for (var animal in lista) {
    animal.emitirSom();
  }
}
