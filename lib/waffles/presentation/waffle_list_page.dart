import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/app_colors.dart';
import '../domain/waffle_entity.dart';
import 'waffle_bloc.dart';
import 'waffle_state.dart';

class WaffleListPage extends StatelessWidget {
  const WaffleListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hot Waffle'),
        centerTitle: false,
        foregroundColor: AppColor.colorText,
        backgroundColor: AppColor.bg2,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.shopping_cart), onPressed: () {}),
          IconButton(icon: const Icon(Icons.person), onPressed: () {}),
        ],
      ),
      body: BlocBuilder<WaffleBloc, WaffleState>(
        builder: (context, state) {
          if (state is WaffleLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is WaffleLoaded) {
            return _buildList(state.waffles);
          } else if (state is WaffleError) {
            return Center(
              child: Text(state.message, style: TextStyle(color: AppColor.accent)),
            );
          }
          return const SizedBox.shrink();
        },
      ),
      bottomSheet: _buildSupportSection(),
    );
  }

  Widget _buildList(List<WaffleEntity> waffles) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: waffles.length,
      itemBuilder: (context, index) {
        final waffle = waffles[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(
                    waffle.imageUrl,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 150,
                      color: Colors.grey[300],
                      child: const Center(child: Icon(Icons.broken_image, color: Colors.grey)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(waffle.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColor.text)),
                const SizedBox(height: 6),
                Text(waffle.about, style: const TextStyle(fontSize: 16, color: AppColor.text)),
                const SizedBox(height: 4),
                Text(waffle.withWhat, style: TextStyle(color: Color.fromRGBO(AppColor.text.red, AppColor.text.green, AppColor.text.blue, 0.7))),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${waffle.price.toStringAsFixed(2)} ₽', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColor.accent)),
                    ElevatedButton(onPressed: () {}, style: buttonStyle, child: const Text('В корзину')),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSupportSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      color: AppColor.bg2,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('💌 Есть вопросы?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColor.text)),
          const SizedBox(height: 8),
          Text('Напиши нам в чат — поможем с выбором!', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: AppColor.text)),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () {}, style: buttonStyle, child: const Text('Написать')),
        ],
      ),
    );
  }
}