import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobitech/data/repository/item_repository_impl.dart';
import 'package:mobitech/data/services/api_service.dart';
import 'package:mobitech/domain/repository/item_repository.dart';
import 'package:mobitech/presentation/bloc/product_bloc.dart';
import 'package:mobitech/presentation/screens/product_list_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MobitechSolutions());
}

class MobitechSolutions extends StatelessWidget {
  const MobitechSolutions({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: MultiProvider(
        providers: [
          Provider<ItemRepository>(
            create: (context) => ItemRepositoryImpl(service: ApiService()),
          ),
        ],
        child: Home(),
      ),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              ProductBloc(itemRepository: context.read<ItemRepository>())
                ..add(FetchItemsEvent()),
        ),
      ],
      child: ProductListScreen(),
    );
  }
}
