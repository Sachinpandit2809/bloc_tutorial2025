import 'package:bloc_tutorial/ui/favourite_app/model/favourite_item_model.dart'
    show FavouriteItemModel;
import 'package:equatable/equatable.dart';

// ignore: constant_identifier_names
enum ListStatus { LOADING, SUCCESS, FAILURE }

class FavouriteState extends Equatable {
  final List<FavouriteItemModel> favouriteItemList;
  List<FavouriteItemModel> tempFavouriteList = [];
  final ListStatus listStatus;
  FavouriteState({
    this.listStatus = ListStatus.LOADING,
    this.tempFavouriteList = const [],
    this.favouriteItemList = const [],
  });

  FavouriteState copyWith({
    List<FavouriteItemModel>? favouriteItemList,
    ListStatus? listStatus,
    List<FavouriteItemModel>? tempFavouriteList,
  }) {
    return FavouriteState(
      favouriteItemList: favouriteItemList ?? this.favouriteItemList,
      listStatus: listStatus ?? this.listStatus,
      tempFavouriteList: tempFavouriteList ?? this.tempFavouriteList,
    );
  }

  @override
  List<Object> get props => [favouriteItemList, listStatus, tempFavouriteList];
}
