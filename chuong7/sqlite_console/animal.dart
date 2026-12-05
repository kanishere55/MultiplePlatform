class Animal {
  //Chặn constructor
  Animal._init();
  static Animal instance = Animal._init();

  void go() {
    print("Animal Go");
  }
}

void main() {
  //Animal a = Animal();//Error
  Animal a = Animal.instance;
  Animal b = Animal.instance;
  a.go();
  print(identical(a, b));
}
