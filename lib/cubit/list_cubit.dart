import 'package:flutter_bloc/flutter_bloc.dart';

import 'list_state.dart';

class ListCubit extends Cubit<ListState>{

  ListCubit() : super(ListState(mData: []));

  ///events
  void addData(Map<String, dynamic> newData){
    var currData = state.mData;
    currData.add(newData);
    emit(ListState(mData: currData));
  }

  void updateData(Map<String, dynamic> updateData, int index){
    var currData = state.mData;
    currData[index] = updateData;
    emit(ListState(mData: currData));
  }

  void deleteData(int index){
    var currData = state.mData;
    currData.removeAt(index);
    emit(ListState(mData: currData));
  }


}