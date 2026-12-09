import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';


part 'favorites_state.dart';

class FavoritesCubit extends Cubit<List<String>> {
  FavoritesCubit() : super([]);
  void fav({required String id}) {
    final items = List<String>.from(state);
    if(items.contains(id)){
      items.remove(id);

    }else{
      items.add(id);
    }
    emit(items);
  }
  bool isFav(String id){
    return state.contains(id);


  }
}
