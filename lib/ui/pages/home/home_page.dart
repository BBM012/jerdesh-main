import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jerdesh_moscow/bloc/bloc/category_bloc.dart';
import 'package:jerdesh_moscow/ui/pages/widget/cate_card.dart';
import 'package:jerdesh_moscow/ui/pages/widget/pop_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();

    context.read<CategoryBloc>().add( CategoryGet());
    context.read<CategoryBloc>().add( PopularGet());
    context.read<CategoryBloc>().add( AnnouncementsGet());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration( 
                      hintText: 'По всей Москве',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(32),
                        borderSide: const BorderSide(color: Colors.blue),
                      ),
                      suffixIcon: Container(
                        margin: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.blue, width: 2),
                        ),
                        child: const Icon(Icons.train, color: Colors.blue),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue, width: 2),
                  ),
                  child: const Icon(Icons.tune, color: Colors.blue),
                ),
              ],
            ),

            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Категории', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('Показать все', style: TextStyle(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 130,
              child: BlocBuilder<CategoryBloc, CategoryState>(
                builder: (context, state) {
                  if (state.categoriesModel == null) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ListView.builder(  
                    scrollDirection: Axis.horizontal,
                    itemCount: state.categoriesModel!.length,
                    itemBuilder: (context, index) {
                      final cate = state.categoriesModel![index];
                      return CateCard(cate: cate);
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
            const Text('Популярные', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            SizedBox(
              height: 100,
              child: BlocBuilder<CategoryBloc, CategoryState>(
                builder: (context, state) {
                  if (state.populariesModel == null) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.populariesModel!.length,
                    itemBuilder: (context, index) {
                      final pop = state.populariesModel![index];
                      return PopCard(pop: pop);
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

           
            Center(
              child: const Text('Последние объявления',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),

            BlocBuilder<CategoryBloc, CategoryState>(
              builder: (context, state) {
                if (state.announcementsmodel == null) {
                  return const Center(child: CircularProgressIndicator());
                }
            
                final results = state.announcementsmodel!.results ?? [];
            
                if (results.isEmpty) {
                  return const Center(child: Text('Нет объявлений'));
                }
            
                return ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    final data = results[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                        side: const BorderSide(color: Colors.red, width: 1),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                data.image ?? '',
                                width: 105,
                                height: 120,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 60),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    data.title ?? '',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(data.description ?? '', maxLines: 2, overflow: TextOverflow.ellipsis),
                                  const SizedBox(height: 4),
                                  Text('${data.price ?? 0} ₽', style: const TextStyle(fontWeight: FontWeight.bold)),
                                  Text(data.phoneNumber ?? ''),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}