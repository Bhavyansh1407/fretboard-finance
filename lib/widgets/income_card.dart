import 'package:flutter/material.dart';
import '../models/expense.dart';

class IncomeCard extends StatelessWidget {
  final Income income;
  final VoidCallback onDelete;-

  const IncomeCard({super.key, required this.income, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(income.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          leading: CircleAvatar(
            backgroundColor:const Color.fromARGB(255, 211, 209, 205),
            child: Icon(
              incomeIcons[income.source] ?? Icons.attach_money,
              color: const Color(0xFF06D6A0),
              size: 22,
            ),
          ),
          title: Text(
            income.title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
          subtitle: Text(
            '${income.source} • ${income.formattedDate}',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
          trailing: Text(
            '+₹${income.amount.toStringAsFixed(2)}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Color(0xFF06D6A0),
            ),
          ),
        ),
      ),
    );
  }
}
