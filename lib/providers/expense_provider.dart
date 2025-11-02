import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  static const String _expensesBoxName = 'expenses';
  static const String _budgetBoxName = 'budget';

  List<Expense> _expenses = [];
  double _budget = 0.0;

  List<Expense> get expenses => _expenses;
  double get budget => _budget;

  double get totalSpent {
    return _expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  double get remainingBudget {
    return _budget - totalSpent;
  }

  Map<String, double> get expensesByCategory {
    final Map<String, double> categoryMap = {};
    for (var expense in _expenses) {
      categoryMap[expense.category] =
          (categoryMap[expense.category] ?? 0.0) + expense.amount;
    }
    return categoryMap;
  }

  ExpenseProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    await _loadExpenses();
    await _loadBudget();
    notifyListeners();
  }

  Future<void> _loadExpenses() async {
    try {
      final box = await Hive.openBox<Expense>(_expensesBoxName);
      _expenses = box.values.toList();
    } catch (e) {
      if (kDebugMode) {
        print('Error loading expenses: $e');
      }
      _expenses = [];
    }
  }

  Future<void> _loadBudget() async {
    try {
      final box = await Hive.openBox(_budgetBoxName);
      _budget = box.get('budget', defaultValue: 0.0) as double;
    } catch (e) {
      if (kDebugMode) {
        print('Error loading budget: $e');
      }
      _budget = 0.0;
    }
  }

  Future<void> addExpense(Expense expense) async {
    try {
      final box = await Hive.openBox<Expense>(_expensesBoxName);
      await box.put(expense.id, expense);
      _expenses.add(expense);
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error adding expense: $e');
      }
      rethrow;
    }
  }

  Future<void> editExpense(Expense expense) async {
    try {
      final box = await Hive.openBox<Expense>(_expensesBoxName);
      await box.put(expense.id, expense);
      final index = _expenses.indexWhere((e) => e.id == expense.id);
      if (index != -1) {
        _expenses[index] = expense;
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error editing expense: $e');
      }
      rethrow;
    }
  }

  Future<void> deleteExpense(String id) async {
    try {
      final box = await Hive.openBox<Expense>(_expensesBoxName);
      await box.delete(id);
      _expenses.removeWhere((e) => e.id == id);
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error deleting expense: $e');
      }
      rethrow;
    }
  }

  Future<void> setBudget(double budget) async {
    try {
      final box = await Hive.openBox(_budgetBoxName);
      await box.put('budget', budget);
      _budget = budget;
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error setting budget: $e');
      }
      rethrow;
    }
  }

  List<Expense> getExpensesByDateRange(DateTime start, DateTime end) {
    return _expenses
        .where((expense) =>
            expense.date.isAfter(start.subtract(const Duration(days: 1))) &&
            expense.date.isBefore(end.add(const Duration(days: 1))))
        .toList();
  }

  double getRemainingBudget() {
    return remainingBudget;
  }
}

