import 'package:flutter/material.dart';

import '../models/todo.dart';
import '../state/todo_controller.dart';
import '../theme.dart';

// Used for both a new todo (todoId == null) and an existing one.
class TodoDetailScreen extends StatefulWidget {
  final String? todoId;

  const TodoDetailScreen({super.key, this.todoId});

  @override
  State<TodoDetailScreen> createState() => _TodoDetailScreenState();
}

class _TodoDetailScreenState extends State<TodoDetailScreen> {
  final _titleController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime? _dueDate;
  Todo? _existing;
  bool _notFound = false;

  bool get _isNew => widget.todoId == null;
  bool get _canSave => _titleController.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    if (!_isNew) {
      _existing = TodoScope.read(context).byId(widget.todoId!);
      if (_existing == null) {
        _notFound = true;
      } else {
        _titleController.text = _existing!.title;
        _noteController.text = _existing!.note;
        _dueDate = _existing!.dueDate;
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _dueDate = picked);
  }

  void _save() {
    final controller = TodoScope.read(context);
    final title = _titleController.text.trim();
    final note = _noteController.text.trim();
    if (_isNew) {
      controller.add(title, note, _dueDate);
    } else {
      controller.update(widget.todoId!, title, note, _dueDate);
    }
    Navigator.pop(context);
  }

  void _delete() {
    TodoScope.read(context).remove(widget.todoId!);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    if (_notFound) {
      return Scaffold(
        appBar: AppBar(title: const Text('Todo')),
        body: const Center(
          child: Text(
            'Todo not found',
            style: TextStyle(fontSize: 18, color: kTextDark),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(_isNew ? 'New Todo' : 'Edit Todo')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              autofocus: _isNew,
              textCapitalization: TextCapitalization.sentences,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _noteController,
              minLines: 3,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Note (optional)',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_today, size: 18),
                    label: Text(
                      _dueDate == null
                          ? 'Add due date'
                          : 'Due ${formatDate(_dueDate!)}',
                    ),
                  ),
                ),
                if (_dueDate != null)
                  IconButton(
                    icon: const Icon(Icons.close),
                    color: kGreen,
                    onPressed: () => setState(() => _dueDate = null),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: _canSave ? _save : null,
                child: const Text('Save'),
              ),
            ),
            if (!_isNew) ...[
              const SizedBox(height: 12),
              SizedBox(
                height: 48,
                child: OutlinedButton(
                  onPressed: _delete,
                  child: const Text('Delete'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
