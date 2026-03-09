import 'package:flutter/material.dart';
import 'package:gyms/features/exercises/presentation/views/widgets/exercise_entry.dart';
import 'package:hive/hive.dart';

class EditableExerciseTable extends StatefulWidget {
  final String exerciseId;
  const EditableExerciseTable({super.key, required this.exerciseId});

  @override
  State<EditableExerciseTable> createState() => _EditableExerciseTableState();
}

class _EditableExerciseTableState extends State<EditableExerciseTable> {
  List<Map<String, TextEditingController>> rows = [];

  @override
  void initState() {
    super.initState();
    _loadFromHive();
  }

  final exerciseTableBox =
      Hive.box('exerciseBox'); // Keep one box for all exercise data

  void _saveToHive() {
    final data = _getSavedData();
    // Use exerciseId as the key for saving this specific exercise's table
    exerciseTableBox.put(widget.exerciseId, data);
  }

  Widget _buildEditableRow(
      Map<String, TextEditingController> rowControllers, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        textDirection: TextDirection.rtl,
        children: [
          _buildTextField(rowControllers['round']!),
          _buildTextField(rowControllers['reps']!),
          _buildTextField(rowControllers['weight']!),
          _buildTextField(rowControllers['rest']!),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => _deleteRow(index),
          ),
        ],
      ),
    );
  }

  void _deleteRow(int index) {
    setState(() {
      // Dispose controllers to prevent memory leaks
      rows[index].forEach((_, controller) => controller.dispose());
      rows.removeAt(index);
    });
  }

  void _loadFromHive() {
    final data = exerciseTableBox.get(widget.exerciseId);

    if (data != null && data is List) {
      setState(() {
        rows = data.map<Map<String, TextEditingController>>((entry) {
          return {
            'round': TextEditingController(text: entry['round']),
            'reps': TextEditingController(text: entry['reps']),
            'weight': TextEditingController(text: entry['weight']),
            'rest': TextEditingController(text: entry['rest']),
          };
        }).toList();
      });
    } else {
      _addNewRow();
    }
  }

  void addEntry(String exerciseId, int set, int reps, double weight, int rest) {
    final entry = ExerciseEntry(
      exerciseId: exerciseId,
      setNumber: set,
      repetitions: reps,
      weight: weight,
      restTime: rest,
    );
    exerciseTableBox.add(entry);
    setState(() {}); // refresh if using StatefulWidget
  }

  void _addNewRow() {
    setState(() {
      rows.add({
        'round': TextEditingController(),
        'reps': TextEditingController(),
        'weight': TextEditingController(),
        'rest': TextEditingController(),
      });
    });
  }

  List<Map<String, String>> _getSavedData() {
    return rows.map((row) {
      return {
        'round': row['round']!.text,
        'reps': row['reps']!.text,
        'weight': row['weight']!.text,
        'rest': row['rest']!.text,
      };
    }).toList();
  }

  void _saveTable() {
    List<Map<String, String>> savedData = _getSavedData();
    debugPrint('Saved Data: $savedData');

    // You can now:
    // - Store it in local storage (shared_preferences / Hive)
    // - Send it to an API
    // - Or just return it via a callback
  }

  @override
  void dispose() {
    for (var row in rows) {
      for (var controller in row.values) {
        controller.dispose();
      }
    }
    super.dispose();
  }

  Widget _buildHeader() {
    return Container(
      margin: const EdgeInsets.only(left: 80),
      color: Colors.amber,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        textDirection: TextDirection.rtl,
        children: [
          Text('الجولة',
              style:
                  TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          Text('التكرار',
              style:
                  TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          Text('الوزن',
              style:
                  TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          Text('الراحة',
              style:
                  TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller) {
    return SizedBox(
      width: 60,
      child: TextField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        textAlign: TextAlign.center,
        decoration: const InputDecoration(
          isDense: true,
          contentPadding: EdgeInsets.symmetric(vertical: 8),
          border: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white30)),
          enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white30)),
          focusedBorder:
              UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeader(),
        ...rows.asMap().entries.map((entry) {
          final index = entry.key;
          final row = entry.value;
          return _buildEditableRow(row, index);
        }),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: _addNewRow,
          icon: const Icon(Icons.add, color: Colors.black),
          label: const Text('إضافة صف', style: TextStyle(color: Colors.black)),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.amber,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        ElevatedButton.icon(
          onPressed: () {
            _saveTable(); // Your internal logic
            _saveToHive();
          },
          icon: const Icon(Icons.save, color: Colors.black),
          label:
              const Text('حفظ التمارين', style: TextStyle(color: Colors.black)),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.amber,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ],
    );
  }
}
