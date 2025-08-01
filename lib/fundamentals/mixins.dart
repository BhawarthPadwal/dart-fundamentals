/// ## Definitions
///
/// *   **Mixin**: A way of reusing a class's code in multiple class hierarchies.
/// *   **Abstract Class**: A class that cannot be instantiated and is meant to be
///     extended by other classes. It can have abstract methods (without a body)
///     and concrete methods.
/// *   **Interface**: A contract that defines a set of methods that a class must
///     implement. In Dart, every class implicitly defines an interface.
library;

/// A mixin that provides a `flutter` method.
mixin Fluttering {
  /// Prints "fluttering" to the console.
  void flutter() {
    print("fluttering");
  }
}

/// An abstract class representing an insect.
abstract class Insect {
  /// Prints "crawling" to the console.
  void crawl() {
    print("crawling");
  }
}

/// An abstract class representing an airborne insect.
///
/// This class extends [Insect] and uses the [Fluttering] mixin.
abstract class AirborneInsect extends Insect with Fluttering {
  /// Prints "buzzing annoyingly" to the console.
  void buzz() {
    print("buzzing annoyingly");
  }
}

/// A class representing a mosquito.
///
/// This class extends [AirborneInsect].
class Mosquito extends AirborneInsect {
  /// Performs a sequence of mosquito actions.
  void doMosquitoThing() {
    crawl();
    flutter();
    buzz();
    print("sucking blood");
  }
}

/// An abstract class representing a bird.
///
/// This class uses the [Fluttering] mixin.
abstract class Bird with Fluttering {
  /// Prints "chirp chirp" to the console.
  void chirp() {
    print("chirp chirp");
  }
}

/// A class representing a swallow.
///
/// This class extends [Bird].
class Swallow extends Bird {
  /// Performs a sequence of swallow actions.
  void doSwallowThing() {
    chirp();
    flutter();
    print("eating mosquitoes");
  }
}

/// A mixin that provides a `peck` method for birds.
///
/// This mixin can only be used with classes that extend [Bird].
mixin Pecking on Bird {
  /// Prints "pecking" and then "chirp chirp" to the console.
  void peck() {
    print("pecking");
    chirp();
  }
}

/// A class representing a sparrow.
///
/// This class extends [Bird] and uses the [Pecking] mixin.
class Sparrow extends Bird with Pecking {}

/// A class representing a blue jay.
///
/// This class extends [Bird] and uses the [Pecking] mixin.
class BlueJay extends Bird with Pecking {}

/// The main entry point of the application.
void main() {
  print("Mosquito's actions:");
  Mosquito m = Mosquito();
  m.doMosquitoThing();
  print('----------');

  print("Swallow's actions:");
  Swallow s = Swallow();
  s.doSwallowThing();
  print('----------');

  print("Sparrow's actions:");
  Sparrow sp = Sparrow();
  sp.peck();
}
