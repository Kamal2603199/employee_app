import 'package:flutter/material.dart';
import '../../data/employee_model.dart';

class EmployeeCard extends StatelessWidget {
  const EmployeeCard({super.key, required this.employee});

  final Employee employee;

  @override
  Widget build(BuildContext contest) {
    final highlighted = employee.isHighlighted;

    return Card(
      key: ValueKey('employee-${employee.id}'),
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      elevation: highlighted ? 3 : 1,
      color: highlighted ? Colors.green.shade50 : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: highlighted ? Colors.green.shade600 : Colors.grey.shade300,
          width: highlighted ? 1.8 : 1.0,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: highlighted ? Colors.green.shade600 : Colors.grey
              .shade400,
          child: Text(
            employee.name.isNotEmpty ? employee.name[0].toUpperCase() : '?',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                employee.name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: highlighted ? Colors.green.shade900 : Colors.black87,
                ),
              ),
            ),
            if (highlighted)
              Tooltip(
                message: 'Active & 5+ Years Completed',
                child: Icon(
                    Icons.verified, color: Colors.green.shade700, size: 20),
              ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${employee.designation} . ${employee.department}',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 2),
              Text(
                'Joining: ${employee.joiningDate
                    .toIso8601String()
                    .split('T')
                    .first} (${employee.yearsOfService} year service)',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
              ),
            ],
          ),
        ),
        trailing: Chip(
          label: Text(
            employee.isActive ? 'Active' : 'Inactive',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: employee.isActive ? Colors.green.shade900 : Colors.red
                  .shade900,
            ),
          ),
          backgroundColor:
          employee.isActive ? Colors.green.shade100 : Colors.red.shade100,
          side: BorderSide.none,
          visualDensity: VisualDensity.compact,
        ),
      ),
    );
  }
}