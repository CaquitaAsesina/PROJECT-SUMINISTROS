import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Campo tipo calendario reutilizable para filtros por fecha.
class DateFilterField extends StatelessWidget {
  final DateTime? selectedDate;
  final ValueChanged<DateTime?> onChanged;
  final String label;

  const DateFilterField({
    super.key,
    required this.selectedDate,
    required this.onChanged,
    this.label = 'Fecha',
  });

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _pickDate(context),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: selectedDate != null
              ? IconButton(
                  icon: const Icon(Icons.clear, size: 18),
                  onPressed: () => onChanged(null),
                )
              : const Icon(Icons.calendar_today, size: 18),
        ),
        child: Text(
          selectedDate == null ? 'Todas las fechas' : DateFormat('dd/MM/yyyy').format(selectedDate!),
        ),
      ),
    );
  }
}
