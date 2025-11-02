# SmartBudget

A modern expense tracker and budgeting app built with Flutter 3.19+ featuring Material 3 UI, local data persistence, and beautiful animations.

## Features

- ✅ Add, edit, and delete expenses
- ✅ Set and edit monthly budget
- ✅ View remaining budget dynamically
- ✅ Statistics with charts by category
- ✅ Local data persistence using Hive
- ✅ Smooth animations and Material 3 design
- ✅ Dark mode support

## Getting Started

### Prerequisites

- Flutter SDK 3.19 or higher
- Dart SDK 3.0 or higher

### Installation

1. Clone the repository:
```bash
git clone <your-repo-url>
cd smart_budget
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate Hive adapters:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── models/
│   └── expense.dart          # Expense model with Hive annotations
├── providers/
│   └── expense_provider.dart # State management with ChangeNotifier
├── screens/
│   ├── home_screen.dart      # Main screen with expense list
│   ├── add_expense_screen.dart # Add/Edit expense form
│   ├── budget_screen.dart    # Budget management
│   └── stats_screen.dart     # Statistics and charts
├── widgets/
│   ├── budget_card.dart      # Budget overview card
│   └── expense_tile.dart     # Expense list item
└── main.dart                 # App entry point
```

## Dependencies

- **provider**: State management
- **hive** & **hive_flutter**: Local data persistence
- **intl**: Date and number formatting
- **fl_chart**: Beautiful charts for statistics
- **flutter_animate**: Smooth animations

## Usage

1. **Set Budget**: Navigate to the Budget tab and set your monthly budget
2. **Add Expenses**: Tap the + button on the Home screen to add expenses
3. **Edit/Delete**: Use the edit/delete icons on each expense
4. **View Stats**: Check the Stats tab for spending breakdown by category

## Building for Production

```bash
flutter build apk --release  # Android
flutter build ios --release  # iOS
```

## License

This project is open source and available under the MIT License.

