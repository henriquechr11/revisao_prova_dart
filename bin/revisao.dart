import 'dart:convert';

abstract class ItemColecao {
  int id;
  String titulo;
  String _autor = ""; 

  ItemColecao(this.id, this.titulo, String autor) {
    this.autor = autor; 
  }

  String get autor => _autor;

  set autor(String valor) {
    if (valor.isEmpty || valor.length < 3) {
      throw Exception("Autor invalido");
    }
    _autor = valor;
  }
}

class Livro extends ItemColecao {
  int paginas;

  Livro(int id, String titulo, String autor, this.paginas) 
      : super(id, titulo, autor);

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'autor': autor,
      'paginas': paginas,
    };
  }
}

void main() {
  try {
    var meuLivro = Livro(1, "diario de um banana", "esqueci", 256);
    print("JSON do Livro: ${jsonEncode(meuLivro.toJson())}");

    var livroErro = Livro(2, "harry potter", "jk rowling", 300);
  } catch (e) {
    print("Erro capturado: ${e.toString()}");
  }
}