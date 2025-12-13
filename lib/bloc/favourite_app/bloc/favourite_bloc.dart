import 'package:bloc/bloc.dart';
import 'package:bloc_tutorial/bloc/favourite_app/bloc/favourite_event.dart';
import 'package:bloc_tutorial/bloc/favourite_app/bloc/favourite_state.dart';
import 'package:bloc_tutorial/ui/favourite_app/repository/favourite_repository.dart';

import '../../../ui/favourite_app/model/favourite_item_model.dart';

class FavouriteBloc extends Bloc<FavouriteEvent, FavouriteState> {
  FavouriteRepository favouriteRepository;
  List<FavouriteItemModel> favouriteList = [];
  FavouriteBloc(this.favouriteRepository) : super(FavouriteState()) {
    on<FetchFavouriteList>(fetchFavouriteList);
    on<FavouriteItem>(favouriteItem);
  }

  void fetchFavouriteList(
    FetchFavouriteList event,
    Emitter<FavouriteState> emit,
  ) async {
    favouriteList = await favouriteRepository.fetchItem();
    emit(
      state.copyWith(
        favouriteItemList: List.from(favouriteList),
        listStatus: ListStatus.SUCCESS,
      ),
    );
  }

  void favouriteItem(FavouriteItem event, Emitter<FavouriteState> emit) async {
    // favouriteList = await favouriteRepository.fetchItem();

    final index = favouriteList.indexWhere(
      (element) => element.id == event.item.id,
    );
    favouriteList[index] = event.item;
     emit(state.copyWith(favouriteItemList: List.from(favouriteList), listStatus:ListStatus.SUCCESS ));

  }
}
