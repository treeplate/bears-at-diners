import 'dart:io';
abstract class Animal {
  Animal(this.name);
  final String name;
  Diner diner;
  Diner operator >>(Diner diner) {
    if(this.diner == null){
      diner.animals.add(this);
      this.diner = diner;
      print("\u001b[0m$this went to ${diner.name}\n");
    } else {
      print("\u001b[31mERR: $this tried to go to ${diner.name} while at ${this.diner.name}.");
    }
    return diner;
  }
  Diner operator <<(Diner diner) {
    if(this.diner == diner){
      diner.orders.removeWhere((Order order){
        return order.orderer == this;
      });
      diner.animals.remove(this);
      this.diner = null;
      print("\u001b[0m$this left ${diner.name}\n");
    } else {
      print("\u001b[31mERR: $this tried to leave ${diner.name} while at ${this.diner?.name ?? 'home'}.");
    }
    return diner;
  }
  void order(Order order) {
    
    if(diner != null){
      if(diner.has(order)) {
          print("\u001b[0m$this ordered $order at ${diner.name}");
          diner.orders.add(order);
      } else {
        print("\u001b[31mERR: $this tried to order $order, which is not on the menu for ${diner.name}");
      }
    } else {
      print("\u001b[31mERR: $this tried to order while not at a diner");
    }
  }
  String toString(){
    return "$name";
  }
}

class Bear extends Animal {
  Bear(String name):super('$name (Bear)');
}

class Order {
  Order(this.orderer, this.order, {this.side});

  final Animal orderer;
  final Food order;
  final Order side;

  String toString(){
    return "$order${side == null ? '' : ' with side of $side'}";
  }
}

enum Food {
  fries,
  cucumbers
}

class Diner {
  Diner(this.name, this.menu);
  final List<Food> menu;
  final String name;
  bool has(Order order) {
    return menu.contains(order.order) && (order.side == null || has(order.side));
  }
  List<Animal> animals = [];
  List<Order> orders = [];
  String toString(){
    return "$name $animals $orders";    
  }
  Animal operator <<(Animal animal) {
    animal >> this;
    return animal;
  }
  Animal operator >>(Animal animal) {
    animal << this;
    return animal;
  }
}

void main() {
  Bear brownbear = Bear("Browny");
  Bear blackbear = Bear("Blacky");
  Diner blackdiner = Diner("Black Bear Diner", [Food.cucumbers]);
  Diner browndiner = Diner("Brown Bear Diner", [Food.cucumbers, Food.fries]);

  brownbear >> browndiner;
  blackbear >> blackdiner;
  blackbear.order(Order(blackbear, Food.cucumbers));
  brownbear.order(Order(brownbear, Food.cucumbers, side: Order(brownbear, Food.fries)));
  blackdiner >> blackbear;

	print("$blackdiner");
  print("$browndiner");
}