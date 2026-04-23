import 'package:flutter/material.dart';


class Americano {
  final String image , name;
  final int price;
  final int id;

  Americano({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });
}
class Capucino  {
  final String image , name;
  final int price;
  final int id;

  Capucino({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });
}
class Ekspress {
  final String image , name;
  final int price;
  final int id;

  Ekspress({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });
}
class Lattle {
  final String image , name;
  final int price;
  final int id;

  Lattle({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });
}
class Makiato {
  final String image , name;
  final int price;
  final int id;

  Makiato({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });
}
class Mokko {
  final String image , name;
  final int price;
  final int id;

  Mokko({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });
}
class AllCoffee{
  final String image , name;
  final int price;
  final int id;

  AllCoffee({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });
}

List <Americano> coffee1 = [
  Americano(
    id: 1,
    name: 'Americano 1+1',
    image: 'assets/Americano.png',
    price: 27),
  Americano(
      id: 2,
      name: 'Americano original',
      image: 'assets/Americano.png',
      price: 12),
  Americano(
      id: 3,
      name: 'Americano special',
      image: 'assets/Americano.png',
      price: 30),
  Americano(
      id: 4,
      name: 'Americano cold',
      image: 'assets/Americano.png',
      price: 12),
  Americano(
      id: 5,
      name: 'Americano warm',
      image: 'assets/Americano.png',
      price: 12),
];
List <Capucino> coffee2 = [
  Capucino(
      id: 6,
      name: 'Capucino 1+1',
      image: 'assets/Capucino.png',
      price: 22),
  Capucino(
      id: 7,
      name: 'Capucino original',
      image: 'assets/Capucino.png',
      price: 13),
  Capucino(
      id: 8,
      name: 'Capucino special',
      image: 'assets/Capucino.png',
      price: 29),
  Capucino(
      id: 9,
      name: 'Capucino cold',
      image: 'assets/Capucino.png',
      price: 11),
  Capucino(
      id: 10,
      name: 'Capucino warm',
      image: 'assets/Capucino.png',
      price: 11),
];
List <Ekspress> coffee3 = [
  Ekspress(
      id: 11,
      name: 'Ekspress 1+1',
      image: 'assets/Ekspress.png',
      price: 28),
  Ekspress(
      id: 12,
      name: 'Ekspress original',
      image: 'assets/Ekspress.png',
      price: 13),
  Ekspress(
      id: 13,
      name: 'Ekspress special',
      image: 'assets/Ekspress.png',
      price: 31),
  Ekspress(
      id: 14,
      name: 'Ekspress cold',
      image: 'assets/Ekspress.png',
      price: 17),
  Ekspress(
      id: 15,
      name: 'Ekspress warm',
      image: 'assets/Ekspress.png',
      price: 17),
];
List <Lattle> coffee4 = [
  Lattle(
      id: 16,
      name: 'Lattle 1+1',
      image: 'assets/Lattle.png',
      price: 27),
  Lattle(
      id: 17,
      name: 'Lattle original',
      image: 'assets/Lattle.png',
      price: 18),
  Lattle(
      id: 18,
      name: 'Lattle special',
      image: 'assets/Lattle.png',
      price: 33),
  Lattle(
      id: 19,
      name: 'Lattle cold',
      image: 'assets/Lattle.png',
      price: 15),
  Lattle(
      id: 20,
      name: 'Lattle warm',
      image: 'assets/Lattle.png',
      price: 15),
];
List <Makiato> coffee5 = [
  Makiato(
      id: 21,
      name: 'Makiato 1+1',
      image: 'assets/Makiato.png',
      price: 22),
  Makiato(
      id: 22,
      name: 'Makiato original',
      image: 'assets/Makiato.png',
      price: 11),
  Makiato(
      id: 23,
      name: 'Makiato special',
      image: 'assets/Makiato.png',
      price: 34),
  Makiato(
      id: 24,
      name: 'Makiato cold',
      image: 'assets/Makiato.png',
      price: 7),
  Makiato(
      id: 25,
      name: 'Makiato warm',
      image: 'assets/Makiato.png',
      price: 7),
];
List <Mokko> coffee6 = [
  Mokko(
      id: 26,
      name: 'Mokko 1+1',
      image: 'assets/Mokko.png',
      price: 21),
  Mokko(
      id: 27,
      name: 'Mokko original',
      image: 'assets/Mokko.png',
      price: 9),
  Mokko(
      id: 28,
      name: 'Mokko special',
      image: 'assets/Mokko.png',
      price: 29),
  Mokko(
      id: 29,
      name: 'Mokko cold',
      image: 'assets/Mokko.png',
      price: 10),
  Mokko(
      id: 30,
      name: 'Mokko warm',
      image: 'assets/Mokko.png',
      price: 10),
];
List <AllCoffee> coffee7 = [
  AllCoffee(
      id: 1,
      name: 'Americano',
      image: 'assets/Americano.png',
      price: 12),
  AllCoffee(
      id: 6,
      name: 'Capucino',
      image: 'assets/Capucino.png',
      price: 13),
  AllCoffee(
      id: 11,
      name: 'Ekspress',
      image: 'assets/Ekspress.png',
      price: 13),
  AllCoffee(
      id: 16,
      name: 'Lattle',
      image: 'assets/Lattle.png',
      price: 18),
  AllCoffee(
      id: 21,
      name: 'Makiato',
      image: 'assets/Makiato.png',
      price: 11),
  AllCoffee(
      id: 26,
      name: 'Mokko',
      image: 'assets/Mokko.png',
      price: 9),
];
