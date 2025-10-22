class Pessoa {
  String _nome;
  String _endereco;
  String _telefone;

  Pessoa(this._nome, this._endereco, this._telefone);

  Pessoa.semEndereco(this._nome, this._telefone) : _endereco = 'Sem endereço';
  Pessoa.somenteNome(this._nome)
      : _endereco = 'Desconhecido',
        _telefone = 'Não informado';

  String get nome => _nome;
  String get endereco => _endereco;
  String get telefone => _telefone;

  set nome(String n) => _nome = n;
  set endereco(String e) => _endereco = e;
  set telefone(String t) => _telefone = t;

  void exibir() {
    print('Nome: $_nome');
    print('Endereço: $_endereco');
    print('Telefone: $_telefone');
  }
}

void main() {
  var p1 = Pessoa('Eduarda', 'Rua das Acácias', '99988-1212');
  var p2 = Pessoa.semEndereco('Paulo', '97777-3333');
  var p3 = Pessoa.somenteNome('Beatriz');

  p1.exibir();
  print('---');
  p2.exibir();
  print('---');
  p3.exibir();
}
