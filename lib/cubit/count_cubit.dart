import 'package:cubit_exp_434/cubit/count_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CountCubit extends Cubit<CountState>{
  ///List<Map> with Cubit
  ///Notes DB with Cubit
  CountCubit() : super(CountState(count: 0, countMultiple2: false));

  ///events
  incrementCount(){
    emit(CountState(count: state.count+1, countMultiple2: (state.count+1)%2==0));
  }

  decrementCount(){
    if(state.count>0){
      emit(CountState(count: state.count-1, countMultiple2: (state.count+1)%2==0));
    }
  }
}