class Animal {
  String nome;
  Animal(this.nome);

  void emitirSom() {
    print('$nome faz um som.');
  }
}

class Cachorro extends Animal {
  Cachorro(String nome) : super(nome);
  @override
  void emitirSom() => print('$nome: Au au!');
}

class Gato extends Animal {
  Gato(String nome) : super(nome);
  @override
  void emitirSom() => print('$nome: Miau!');
}

class Cavalo extends Animal {
  Cavalo(String nome) : super(nome);
  @override
  void emitirSom() => print('$nome: Irrrí!');
}

class Veterinario {
  void examinar(Animal a) {
    print('Examinando ${a.nome}...');
    a.emitirSom();
  }
}

void main() {
  var vet = Veterinario();
  vet.examinar(Cachorro('Simba'));
  vet.examinar(Gato('Tina'));
  vet.examinar(Cavalo('Faísca'));
}
