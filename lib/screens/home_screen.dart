import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/expense_provider.dart';
import '../models/expense.dart';
import '../widgets/budget_card.dart';
import '../widgets/expense_tile.dart';
import 'add_expense_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SmartBudget',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        elevation: 0,
      ),
      body: Consumer<ExpenseProvider>(
        builder: (context, provider, child) {
          final expenses = provider.expenses;
          final totalBudget = provider.budget;
          final remainingBudget = provider.remainingBudget;
          final totalSpent = provider.totalSpent;

          // Sort expenses by date (newest first)
          final sortedExpenses = List<Expense>.from(expenses)
            ..sort((a, b) => b.date.compareTo(a.date));

          return Column(
            children: [
              BudgetCard(
                totalBudget: totalBudget,
                remainingBudget: remainingBudget,
                totalSpent: totalSpent,
              ),
              Expanded(
                child: sortedExpenses.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.receipt_long_outlined,
                              size: 80,
                              color: Colors.grey[400],
                            )
                                .animate()
                                .scale(delay: 200.ms, duration: 600.ms)
                                .shimmer(delay: 800.ms, duration: 1200.ms),
                            const SizedBox(height: 16),
                            Text(
                              'No expenses yet',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.w500,
                                  ),
                            )
                                .animate()
                                .fadeIn(delay: 400.ms, duration: 400.ms),
                            const SizedBox(height: 8),
                            Text(
                              'Tap the + button to add your first expense',
                              style:
                                  Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: Colors.grey[500],
                                      ),
                              textAlign: TextAlign.center,
                            )
                                .animate()
                                .fadeIn(delay: 600.ms, duration: 400.ms),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 80),
                        itemCount: sortedExpenses.length,
                        itemBuilder: (context, index) {
                          final expense = sortedExpenses[index];
                          return ExpenseTile(
                            expense: expense,
                            onEdit: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AddExpenseScreen(
                                    expense: expense,
                                  ),
                                ),
                              );
                            },
                            onDelete: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: const Text('Delete Expense'),
                                  content: Text(
                                    'Are you sure you want to delete "${expense.title}"?',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('Cancel'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        provider.deleteExpense(expense.id);
                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text('Expense deleted'),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                      },
                                      style: TextButton.styleFrom(
                                        foregroundColor: Colors.red,
                                      ),
                                      child: const Text('Delete'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddExpenseScreen(),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Expense'),
      )
          .animate()
          .scale(delay: 200.ms, duration: 400.ms)
          .shimmer(delay: 600.ms, duration: 2000.ms),
    );
  }
}

