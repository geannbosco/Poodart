class Animal {
  String nome;
  Animal(this.nome);
  void emitirSom() => print('$nome fez um som.');
}

class Cachorro extends Animal {
  Cachorro(String nome) : super(nome);
  @override
  void emitirSom() => print('$nome: Au au!');
  void correr() => print('$nome está correndo!');
}

class Cavalo extends Animal {
  Cavalo(String nome) : super(nome);
  @override
  void emitirSom() => print('$nome: Irrrí!');
  void correr() => print('$nome está galopando!');
}

class Gato extends Animal {
  Gato(String nome) : super(nome);
  @override
  void emitirSom() => print('$nome: Miau!');
}

void main() {
  List<Animal> jaulas = [
    Cachorro('Bob'),
    Cavalo('Relâmpago'),
    Gato('Luna'),
    Cachorro('Toby'),
    Cavalo('Raio'),
    Gato('Mimi'),
    Cachorro('Ted'),
    Gato('Bela'),
    Cavalo('Tornado'),
    Cachorro('Lulu'),
  ];

  for (var animal in jaulas) {
    print('\nNa jaula está: ${animal.nome}');
    animal.emitirSom();

    if (animal is Cachorro) {
      animal.correr();
    } else if (animal is Cavalo) {
      animal.correr();
    }
  }
}
