class Animal {
  String nome;
  String tipo;

  Animal(this.nome, this.tipo);

  void emitirSom() {
    print('$nome fez um som qualquer.');
  }
}

class Cachorro extends Animal {
  Cachorro(String nome) : super(nome, 'Carnívoro');

  @override
  void emitirSom() {
    print('$nome: Au au!');
  }

  void correr() {
    print('$nome está correndo no quintal.');
  }
}

class Cavalo extends Animal {
  Cavalo(String nome) : super(nome, 'Herbívoro');

  @override
  void emitirSom() {
    print('$nome: Irrrí!');
  }

  void correr() {
    print('$nome está galopando rápido.');
  }
}

class Gato extends Animal {
  Gato(String nome) : super(nome, 'Carnívoro');

  @override
  void emitirSom() {
    print('$nome: Miau!');
  }

  void pular() {
    print('$nome pulou no sofá.');
  }
}

void main() {
  var c = Cachorro('Spike');
  var g = Gato('Mel');
  var h = Cavalo('Relâmpago');

  c.emitirSom();
  c.correr();

  g.emitirSom();
  g.pular();

  h.emitirSom();
  h.correr();
}
