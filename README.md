# Flutter Counter Navigation App

A beginner-friendly Flutter app that demonstrates core Flutter concepts through a simple counter with multi-screen navigation.

---

## Screens

| Screen | Description |
|--------|-------------|
| **Home** | Shows the counter value with Increment and Open Details buttons |
| **Details** | Receives and displays the counter value passed via `Navigator.push()` |
| **About** | Two-tab view (Overview + Tech Stack) built with `TabBar` / `TabBarView` |

---

## Flutter Concepts Demonstrated

### 1. `StatefulWidget` + `setState()`
Counter state lives in `_MainScreenState` and is passed down to `HomeScreen` as a prop. Calling `onIncrement()` triggers `setState()` in the parent, rebuilding the UI.

```dart
void _incrementCounter() {
  setState(() {
    _counterValue++;
  });
}
```

### 2. `initState()` and `dispose()`
Every screen prints a debug message when it mounts and unmounts — watch the console to see the Flutter lifecycle in action.

```dart
@override
void initState() {
  super.initState();
  debugPrint('HomeScreen: initState called');
}

@override
void dispose() {
  debugPrint('HomeScreen: dispose called');
  super.dispose();
}
```

### 3. `Navigator.push()` and `Navigator.pop()`
Tapping **Open Details** pushes the Details screen onto the navigation stack with the current counter value. The **Back** button (and AppBar back arrow) call `Navigator.pop()`.

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => DetailsScreen(counterValue: widget.counterValue),
  ),
);

// In DetailsScreen:
Navigator.pop(context);
```

### 4. `BottomNavigationBar`
Switching tabs with the bottom bar is managed by `_selectedIndex` in `_MainScreenState`. The counter value is preserved when switching between Home and About because state lives in the parent.

```dart
BottomNavigationBar(
  currentIndex: _selectedIndex,
  onTap: (index) => setState(() => _selectedIndex = index),
  items: const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.info_outline), label: 'About'),
  ],
)
```

### 5. `TabBar` and `TabBarView`
The About screen uses a `TabController` (with `SingleTickerProviderStateMixin`) to drive two sub-tabs.

```dart
class _AboutScreenState extends State<AboutScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose(); // Always dispose controllers!
    super.dispose();
  }
}
```

---

## Project Structure

```
lib/
├── main.dart               # App entry point + MainScreen (BottomNavigationBar)
└── screens/
    ├── home_screen.dart    # Counter UI + navigation to Details
    ├── details_screen.dart # Receives & displays counter value
    └── about_screen.dart   # TabBar + TabBarView with app info
```

---

## Getting Started

```bash
# 1. Get dependencies
flutter pub get

# 2. Run on a connected device or emulator
flutter run

# 3. (Optional) Run tests
flutter test
```

Requires Flutter SDK ≥ 3.0.0.

---

## State Management Approach

State is **lifted up** to `_MainScreenState` (the parent). The counter value flows *down* to `HomeScreen` as a parameter, and the increment callback flows *down* as a `VoidCallback`. This is the canonical beginner pattern before introducing Provider, Riverpod, or Bloc.

```
_MainScreenState (_counterValue, _incrementCounter)
        │
        ├─── HomeScreen(counterValue, onIncrement)
        │          └─── DetailsScreen(counterValue)   ← pushed via Navigator
        │
        └─── AboutScreen()
```
