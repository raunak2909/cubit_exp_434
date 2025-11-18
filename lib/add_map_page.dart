import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/list_cubit.dart';

class AddMapPage extends StatelessWidget {
  const AddMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Map'),
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          context.read<ListCubit>().addData({
            "title": "Life",
            "desc": "Life is beautiful.",
          });
        }, child: Text("Add")),
      ),
    );
  }
}
