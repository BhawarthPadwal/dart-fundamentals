# flutter_fundamentals

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Mixins

This project includes a file `lib/fundamentals/mixins.dart` that demonstrates the use of mixins in Dart.

### Definitions

*   **Mixin**: A way of reusing a class's code in multiple class hierarchies.
*   **Abstract Class**: A class that cannot be instantiated and is meant to be extended by other classes. It can have abstract methods (without a body) and concrete methods.
*   **Interface**: A contract that defines a set of methods that a class must implement. In Dart, every class implicitly defines an interface.

The file includes the following:

- **`Fluttering`**: A mixin that provides a `flutter` method.
- **`Insect`**: An abstract class representing an insect.
- **`AirborneInsect`**: An abstract class that extends `Insect` and uses the `Fluttering` mixin.
- **`Mosquito`**: A class that extends `AirborneInsect`.
- **`Bird`**: An abstract class that uses the `Fluttering` mixin.
- **`Swallow`**: A class that extends `Bird`.
- **`Pecking`**: A mixin that can only be used with classes that extend `Bird`.
- **`Sparrow`**: A class that extends `Bird` and uses the `Pecking` mixin.
- **`BlueJay`**: A class that extends `Bird` and uses the `Pecking` mixin.

To run the example, execute the `main` function in `lib/fundamentals/mixins.dart`.
