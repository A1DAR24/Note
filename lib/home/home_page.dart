import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note/add/add_page.dart';
import 'package:note/deteil/deteil_page.dart';
import 'package:note/main.dart';
import 'home_state.dart';
import 'home_view_model.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeCubit cubit;
  @override
  void initState() {
    super.initState();
    //  final db = MockDatadase();
    // final repo = TodoRepositoryImpl(database);
    final vm = HomeViewModel(repo: repository);
    cubit = HomeCubit(vm: vm)..init();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: BlocConsumer<HomeCubit, HomeState>(
        listenWhen: (previous, current) => previous.error != current.error,
        listener: (context, state) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Вы не заполнили название задачи')),
          );
        },

        builder: (context, state) {
          if (state.isLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (state.error != null) {
            return Scaffold(
              appBar: AppBar(title: const Text("Todo List")),
              body: Center(child: Text("Ошибка: ${state.error}")),
            );
          }

          return Scaffold(
            appBar: AppBar(title: const Text("Заметки")),
            body: Column(
              children: [
                // Поле поиска
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Искать заметки",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    itemCount: state.items.length,
                    itemBuilder: (context, index) {
                      final item = state.items[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 219, 220, 217),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ListTile(
                          title: Text(
                            item.title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                item.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [

                                
                              Text(
                                item.createdAt.substring(
                                  0,
                                  16,
                                ), // Обрезаем лишние миллисекунды для чистоты
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),],
                              ),
                            ],
                          ),
                          trailing: PopupMenuButton<String>(
                            icon: const Icon(Icons.more_horiz),
                            onSelected: (val) =>
                                context.read<HomeCubit>().deleteNote(item.id),
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: 'delete',
                                child: Text(
                                  'Удалить',
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          ),
                          onTap: () async {
                            final bool? needRefresh = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DeteilPage(note: item),
                              ),
                            );
                            if (needRefresh == true) {
                              cubit.init();
                            }
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () async {
                final bool? needRefresh = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AddPage()),
                );
                if (needRefresh == true) {
                  cubit.init();
                }
              },
              child: const Icon(Icons.add, color: Colors.blue),
            ),
          );
        },
      ),
    );
  }
}
