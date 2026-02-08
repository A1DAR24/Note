import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:note/database/app_database.dart';
import 'package:note/main.dart';

class DeteilPage extends StatefulWidget {
  final Note note;
  const DeteilPage({super.key, required this.note});

  @override
  State<DeteilPage> createState() => _DeteilPageState();
}

class _DeteilPageState extends State<DeteilPage> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionContoller;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note.title);
    _descriptionContoller = TextEditingController(
      text: widget.note.description,
    );
  }

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8), // Светлый фон как на макете
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Детали',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Верхняя картинка (замените на ваш путь к ассету)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Image.asset(
                'assets/images/image1.png', 
                height: 400,
                fit: BoxFit.contain,
              ),
            ),
            
            // Контейнер с полями ввода
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F1F1).withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Название", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 8),
                    _buildTextField(_titleController, "Введите название"),
                    
                    const SizedBox(height: 16),
                    
                    const Text("Описание", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 8),
                    _buildTextField(_descriptionContoller, "Введите описание", maxLines: 5),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: ()  async {
                await database.updateNote(
                  widget.note.id,
                  NotesCompanion(
                    title: Value(_titleController.text),
                    description: Value(_descriptionContoller.text),
                  ),
                );

                // 2. Проверяем, что виджет еще находится в дереве (безопасность context)
                if (context.mounted) {
                  // 3. Закрываем текущий экран и возвращаем результат 'true'
                  Navigator.pop(context, true);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF007AFF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Сохранить',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint, {int maxLines = 1}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFD1D1D1)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFD1D1D1)),
        ),
      ),
    );
  }
}
