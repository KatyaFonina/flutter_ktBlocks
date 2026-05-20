import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/app_colors.dart';
import 'waffles/data/waffle_data.dart';
import 'waffles/data/waffle_repository_impl.dart';
import 'waffles/domain/get_waffles.dart';
import 'waffles/presentation/waffle_bloc.dart';
import 'waffles/presentation/waffle_event.dart';
import 'waffles/presentation/waffle_list_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Создаём зависимости (Composition Root)
    final dataSource = WaffleLocalDataSource();
    final repository = WaffleRepositoryImpl(dataSource: dataSource);
    final getWaffles = GetWafflesUseCase(repository);
    final waffleBloc = WaffleBloc(getWaffles: getWaffles);

    return MaterialApp(
      title: 'Waffle',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: AppColor.bg),
      home: BlocProvider(
        create: (_) => waffleBloc..add(LoadWaffles()),
        child: const WaffleListPage(),
      ),
    );
  }
}