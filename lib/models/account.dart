import 'dart:convert';

class Account {
  String id;
  String name;
  String lastName;
  double balance;
  String? accountType;

  Account({
    required this.id,
    required this.name,
    required this.lastName,
    required this.balance,
    required this.accountType,
  });

//fromMap e toMap para facilitar a conversão entre Map e instâncias da classe Account.
  factory Account.fromMap(Map<String, dynamic> map) {
    return Account(
      id: map['id'] as String,
      name: map['name'] as String,
      lastName: map['lastName'] as String,
      balance: (map['balance'] as num).toDouble(),
      accountType: (map['accountType'] != null) ? map['accountType'].toString(): null,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'lastName': lastName,
      'balance': balance,
      'accountType': accountType,
    };
  }

//copyWith para permitir a cópia de instâncias da classe Account com a alteração de apenas alguns atributos.
  Account copyWith({
    String? id,
    String? name,
    String? lastName,
    double? balance,
    String? accountType,
  }) {
    return Account(
      id: id ?? this.id,
      name: name ?? this.name,
      lastName: lastName ?? this.lastName,
      balance: balance ?? this.balance,
      accountType: accountType ?? this.accountType,
    );
  }

//toJson e fromJson para converter instâncias da classe Account para e a partir de representações JSON.
  factory Account.fromJson(String source) =>
      Account.fromMap(json.decode(source) as Map<String, dynamic>);
  
  String toJson() => json.encode(toMap());

//toString, == e hashCode para facilitar a depuração e comparação de objetos Account, garantindo a consistência no tratamento de dados.
  @override
  String toString() {
    return 'Conta (id: $id, nome: $name, sobrenome: $lastName, saldo: $balance, tipo de conta: $accountType)';
  }

  @override
  bool operator ==(covariant Account other) {
    if (identical(this, other)) return true;

    return
        other.id == id &&
        other.name == name &&
        other.lastName == lastName &&
        other.balance == balance &&
        other.accountType == accountType;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        lastName.hashCode ^
        balance.hashCode ^
        accountType.hashCode;
  }
}