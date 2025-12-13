import 'package:bloc_tutorial/ui/favourite_app/model/favourite_item_model.dart';
import 'package:equatable/equatable.dart';

abstract class FavouriteEvent extends Equatable {
  const FavouriteEvent();
  @override
  List<Object> get props => [];
}

class FetchFavouriteList extends FavouriteEvent {
  @override
  List<Object> get props => [];
}

class FavouriteItem extends FavouriteEvent {
  final FavouriteItemModel item;

  const FavouriteItem({required this.item});
  @override
  List<Object> get props => [item];
}
