import 'package:flutter/material.dart';
import '../models/expense.dart';

class AddIncomeModal extends StatefulWidget {
  final Function(Income) onAddIncome;

  const AddIncomeModal({super.key, required this.onAddIncome});

  @override
  State<AddIncomeModal> createState() => _AddIncomeModalState();
}

class _AddIncomeModalState extends State<AddIncomeModal> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime? _selectedDate;
  String _selectedSource = 'Salary';

  void _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 10),
      lastDate: now,
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _submit() {
    final title = _titleController.text.trim();
    final amount = double.tryParse(_amountController.text.trim());

    if (title.isEmpty ||
        amount == null ||
        amount <= 0 ||
        _selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          duration: Duration(seconds: 2),
          content: Text(
            'Please fill all fields correctly.',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
          ),
        ),
      );
      return;
    }

    widget.onAddIncome(
      Income(
        id: DateTime.now().toString(),
        title: title,
        amount: amount,
        date: _selectedDate!,
        source: _selectedSource,
      ),
    );

    Navigator.pop(context);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.arrow_downward,
                  color: const Color(0xFF06D6A0),
              ),
              const  SizedBox(width: 10),   
              const Text(
                'Add Income',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Title',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Amount (₹)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _selectedSource,
            decoration: const InputDecoration(
              labelText: 'Income Source',
              border: OutlineInputBorder(),
            ),
            items: incomeIcons.keys.map((source) {
              return DropdownMenuItem(
                value: source,
                child: Row(
                  children: [
                    Icon(
                      incomeIcons[source],
                      color: const Color(0xFF06D6A0),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(source),
                  ],
                ),
              );
            }).toList(),
            onChanged: (val) => setState(() => _selectedSource = val!),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                _selectedDate == null
                    ? 'No date selected'
                    : 'Date: ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                style: const TextStyle(fontSize: 14),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: _pickDate,
                icon: const Icon(Icons.calendar_today, size: 15),
                label: const Text('Pick Date'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF06D6A0),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Save Income', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }
}
