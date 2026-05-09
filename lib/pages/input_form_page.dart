import 'package:flutter/material.dart';
import 'package:mindora/utils/colors.dart';

class InputFormPage extends StatefulWidget {
  const InputFormPage({super.key});

  @override
  State<InputFormPage> createState() => _InputFormPageState();
}

class _InputFormPageState extends State<InputFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _activityController = TextEditingController();
  final _sleepController = TextEditingController();
  final _notesController = TextEditingController();

  double _stressLevel = 5;
  String _selectedMood = '😐';

  final List<Map<String, String>> _moods = [
    {'emoji': '😊', 'label': 'Happy', 'color': '0xFFFFD54F'},
    {'emoji': '😐', 'label': 'Neutral', 'color': '0xFF90CAF9'},
    {'emoji': '😔', 'label': 'Sad', 'color': '0xFFB0BEC5'},
    {'emoji': '😫', 'label': 'Stressed', 'color': '0xFFE57373'},
  ];

  @override
  void dispose() {
    _activityController.dispose();
    _sleepController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Typically save to database or API here
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Kondisi harian berhasil dicatat!'),
          backgroundColor: AppColors.primary,
          behavior: SnackBarBehavior.floating,
        ),
      );

      // Return to previous screen after a short delay
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) Navigator.pop(context);
      });
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _activityController.clear();
    _sleepController.clear();
    _notesController.clear();
    setState(() {
      _stressLevel = 5;
      _selectedMood = '😐';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Kondisi'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Activity
              const Text('Aktivitas Hari Ini', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _activityController,
                decoration: const InputDecoration(
                  hintText: 'Cth: Mengerjakan tugas, Belajar...',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Field tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Mood Selector
              const Text('Mood Hari Ini', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: _moods.map((moodData) {
                  final isSelected = _selectedMood == moodData['emoji'];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedMood = moodData['emoji']!;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isSelected 
                            ? AppColors.primary.withOpacity(0.2) 
                            : AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? AppColors.primary : Colors.transparent,
                          width: 2,
                        ),
                        boxShadow: [
                          if (!isSelected)
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(moodData['emoji']!, style: const TextStyle(fontSize: 32)),
                          const SizedBox(height: 4),
                          Text(
                            moodData['label']!,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              color: isSelected ? AppColors.primary : AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // Stress Level
              const Text('Tingkat Stres (1-10)', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Slider(
                      value: _stressLevel,
                      min: 1,
                      max: 10,
                      divisions: 9,
                      label: _stressLevel.round().toString(),
                      activeColor: AppColors.accent,
                      inactiveColor: AppColors.accent.withOpacity(0.2),
                      onChanged: (value) {
                        setState(() {
                          _stressLevel = value;
                        });
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('Santai', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                          Text('Sangat Stres', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Sleep Hours
              const Text('Jam Tidur', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _sleepController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: 'Cth: 7',
                  suffixText: 'Jam',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Field tidak boleh kosong';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Jam tidur harus berupa angka';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Notes
              const Text('Catatan Harian (Opsional)', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Bagaimana perasaanmu hari ini?',
                ),
              ),
              const SizedBox(height: 40),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _resetForm,
                      child: const Text('Reset'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _submitForm,
                      child: const Text('Simpan'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
