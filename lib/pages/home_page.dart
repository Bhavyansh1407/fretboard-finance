import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../widgets/add_expense_modal.dart';
import '../widgets/add_income_modal.dart';
import '../widgets/expense_card.dart';
import '../widgets/income_card.dart';
import '../widgets/balance_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  final List<Expense> _expenses = [];
  final List<Income> _incomes = [];
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _openAddExpenseModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => AddExpenseModal(onAddExpense: _addExpense),
    );
  }

  void _openAddIncomeModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => AddIncomeModal(onAddIncome: _addIncome),
    );
  }

  void _addExpense(Expense expense) {
    setState(() => _expenses.insert(0, expense));
  }

  void _addIncome(Income income) {
    setState(() => _incomes.insert(0, income));
  }

  void _deleteExpense(String id) {
    setState(() => _expenses.removeWhere((e) => e.id == id));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Expense deleted'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _deleteIncome(String id) {
    setState(() => _incomes.removeWhere((i) => i.id == id));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Income deleted'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              floating: true,
              snap: true,
              title: const Text(
                'EXPENSE TRACKER',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ),
              centerTitle: true,
              backgroundColor: const Color(0xFF8264DB),
              bottom: TabBar(
                controller: _tabController,
                indicatorColor: Colors.white,
                indicatorWeight: 3,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white60,
                tabs: const [
                  Tab(
                    icon: Icon(Icons.arrow_upward, size: 18),
                    text: 'Expenses',
                  ),
                  Tab(
                    icon: Icon(Icons.arrow_downward, size: 18),
                    text: 'Income',
                  ),
                ],
              ),
            ),
          ];
        },
        body: Column(
          children: [
            BalanceCard(expenses: _expenses, incomes: _incomes),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                                    
                  // Expenses Tab
                  _expenses.isEmpty
                      ? _buildEmptyState(
                          icon: Icons.receipt_long,
                          message: 'No expenses yet',
                          subtitle: 'Tap the button below to add an expense',
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.only(bottom: 90),
                          itemCount: _expenses.length,
                          itemBuilder: (ctx, index) => ExpenseCard(
                            expense: _expenses[index],
                            onDelete: () => _deleteExpense(_expenses[index].id),
                          ),
                        ),

                  // Income Tab
                  _incomes.isEmpty
                      ? _buildEmptyState(
                          icon: Icons.savings,
                          message: 'No income added yet',
                          subtitle: 'Tap the button below to add income',
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.only(bottom: 90),
                          itemCount: _incomes.length,
                          itemBuilder: (ctx, index) => IncomeCard(
                            income: _incomes[index],
                            onDelete: () => _deleteIncome(_incomes[index].id),
                          ),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: AnimatedBuilder(
        animation: _tabController,
        builder: (context, _) {
          final isExpenseTab = _tabController.index == 0;
          return FloatingActionButton.extended(
            onPressed: isExpenseTab
                ? _openAddExpenseModal
                : _openAddIncomeModal,
            backgroundColor: isExpenseTab
                ? const Color(0xFF8264DB)
                : const Color(0xFF06D6A0),
            foregroundColor: Colors.white,
            icon: Icon(isExpenseTab ? Icons.remove : Icons.add),
            label: Text(isExpenseTab ? 'Add Expense' : 'Add Income'),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String message,
    required String subtitle,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
