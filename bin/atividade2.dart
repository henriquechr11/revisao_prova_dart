import 'dart:convert';

abstract class Pet {
  int id;
  String nome;
  double _peso;





  Pet(this.id, this.nome, double pesoInicial) : _peso = 0.1 {
    this.peso = pesoInicial; 
  }




  double get peso => _peso;

  set peso(double valor) {
    if (valor <= 0) {
      throw Exception("Precisa ser maior que zero");
    }
    _peso = valor;
  }

  void engordar(double ganho) {
    peso = _peso + ganho;
  }

  Map<String, dynamic> toJson();
}

class Cachorro extends Pet {
  String raca;

  Cachorro({



    required int id, 

    required String nome, 

    required double peso, 

    required this.raca

  }) : super(id, nome, peso);




  factory Cachorro.fromJson(Map<String, dynamic> json) {
    return Cachorro(



      id: json['id'],
      nome: json['nome'],
      peso: (json['peso'] as num).toDouble(),
      raca: json['raca'],



    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'peso': peso,
      'raca': raca,
    };
  }
}