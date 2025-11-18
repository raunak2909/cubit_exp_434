import 'package:cubit_exp_434/add_map_page.dart';
import 'package:cubit_exp_434/cubit/list_cubit.dart';
import 'package:cubit_exp_434/cubit/list_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('List')),
      body: BlocBuilder<ListCubit, ListState>(
        builder: (_, state) {
          return state.mData.isNotEmpty
              ? ListView.builder(
            itemCount: state.mData.length,
              itemBuilder: (_, index){
                return ListTile(
                  title: Text(state.mData[index]["title"]),
                  subtitle: Text(state.mData[index]["desc"]),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(onPressed: (){
                        context.read<ListCubit>().updateData({
                          "title": "Life Updated",
                          "desc": "Life is Amazing.",
                        }, index);
                      }, icon: Icon(Icons.edit)),
                      IconButton(onPressed: (){
                        context.read<ListCubit>().deleteData(index);
                      }, icon: Icon(Icons.delete, color: Colors.red,)),
                    ],
                  ),
                );
          })
              : Center(child: Text('No Data yet!!'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => AddMapPage(),));
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
