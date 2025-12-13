import 'package:bloc/bloc.dart';
import 'package:bloc_tutorial/bloc/favourite_app/bloc/favourite_event.dart';
import 'package:bloc_tutorial/bloc/favourite_app/bloc/favourite_state.dart';
import 'package:bloc_tutorial/ui/favourite_app/repository/favourite_repository.dart';

import '../../../ui/favourite_app/model/favourite_item_model.dart';

class FavouriteBloc extends Bloc<FavouriteEvent, FavouriteState> {
  FavouriteRepository favouriteRepository;
  List<FavouriteItemModel> favouriteList = [];
  List<FavouriteItemModel> tempFavouriteList = [];

  FavouriteBloc(this.favouriteRepository) : super(FavouriteState()) {
    on<FetchFavouriteList>(fetchFavouriteList);
    on<FavouriteItem>(favouriteItem);
    on<SelectItem>(selectItem);
    on<UnSelectItem>(unSelectItem);
    on<DeleteItem>(deleteItem);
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

    // if (event.item.isFavourite) {
    //   if (tempFavouriteList.contains(favouriteList[index])) {
    //     tempFavouriteList.remove(favouriteList[index]);
    //     tempFavouriteList.add(event.item);
    //   }
    // } else {
    //   if (tempFavouriteList.contains(favouriteList[index])) {
    //     tempFavouriteList.remove(favouriteList[index]);
    //     tempFavouriteList.add(event.item);
    //   }
    // }

    if (tempFavouriteList.contains(favouriteList[index])) {
      tempFavouriteList
        ..remove(favouriteList[index])
        ..add(event.item);
    }

    favouriteList[index] = event.item;
    emit(
      state.copyWith(
        favouriteItemList: List.from(favouriteList),
        tempFavouriteList: List.from(tempFavouriteList),
      ),
    );
  }

  void selectItem(SelectItem event, Emitter<FavouriteState> emit) {
    tempFavouriteList.add(event.item);
    emit(state.copyWith(tempFavouriteList: List.from(tempFavouriteList)));
  }

  void unSelectItem(UnSelectItem event, Emitter<FavouriteState> emit) {
    tempFavouriteList.remove(event.item);
    emit(state.copyWith(tempFavouriteList: List.from(tempFavouriteList)));
  }

  void deleteItem(DeleteItem event, Emitter<FavouriteState> emit) {
    for (int i = 0; i < tempFavouriteList.length; i++) {
      favouriteList.remove(tempFavouriteList[i]);
    }
    tempFavouriteList.clear();
    emit(
      state.copyWith(
        favouriteItemList: List.from(favouriteList),
        tempFavouriteList: List.from(tempFavouriteList),
      ),
    );
  }
}
