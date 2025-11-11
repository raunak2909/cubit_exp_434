import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/count_cubit.dart';

class AddCountPage extends StatelessWidget {
  const AddCountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Count'),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){
              context.read<CountCubit>().incrementCount();
            }, child: Text('+')),
            ElevatedButton(onPressed: (){
              context.read<CountCubit>().decrementCount();
            }, child: Text('-')),
          ],
        ),
      )
    );
  }
}
