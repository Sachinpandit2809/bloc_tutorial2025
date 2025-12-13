import 'package:bloc_tutorial/bloc/favourite_app/bloc/favourite_bloc.dart';
import 'package:bloc_tutorial/bloc/favourite_app/bloc/favourite_event.dart';
import 'package:bloc_tutorial/bloc/favourite_app/bloc/favourite_state.dart';
import 'package:bloc_tutorial/ui/favourite_app/model/favourite_item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavouriteAppScreen extends StatefulWidget {
  const FavouriteAppScreen({super.key});

  @override
  State<FavouriteAppScreen> createState() => _FavouriteAppScreenState();
}

class _FavouriteAppScreenState extends State<FavouriteAppScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<FavouriteBloc>().add(FetchFavouriteList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo App"),
        actions: [
          BlocBuilder<FavouriteBloc, FavouriteState>(
            builder: (context, state) {
              return state.tempFavouriteList.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        context.read<FavouriteBloc>().add(DeleteItem());
                      },
                      icon: Icon(Icons.delete, color: Colors.red),
                    )
                  : SizedBox();
            },
          ),
        ],
      ),
      body: BlocBuilder<FavouriteBloc, FavouriteState>(
        builder: (context, state) {
          switch (state.listStatus) {
            case ListStatus.LOADING:
              return Center(child: CircularProgressIndicator());
            case ListStatus.FAILURE:
              return Center(child: Text("FAILED TO LOAD"));
            case ListStatus.SUCCESS:
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: state.favouriteItemList.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        leading: Checkbox(
                          value:
                              state.tempFavouriteList.contains(
                                state.favouriteItemList[index],
                              )
                              ? true
                              : false,
                          onChanged: (v) {
                            if (v!) {
                              context.read<FavouriteBloc>().add(
                                SelectItem(
                                  item: state.favouriteItemList[index],
                                ),
                              );
                            } else {
                              context.read<FavouriteBloc>().add(
                                UnSelectItem(
                                  item: state.favouriteItemList[index],
                                ),
                              );
                            }
                          },
                        ),
                        trailing: IconButton(
                          onPressed: () {
                            FavouriteItemModel favouriteItemModel =
                                FavouriteItemModel(
                                  id: state.favouriteItemList[index].id,
                                  value: state.favouriteItemList[index].value,
                                  isFavourite:
                                      state.favouriteItemList[index].isFavourite
                                      ? false
                                      : true,
                                );
                            context.read<FavouriteBloc>().add(
                              FavouriteItem(item: favouriteItemModel),
                            );
                          },
                          icon: state.favouriteItemList[index].isFavourite
                              ? Icon(Icons.favorite, color: Colors.red)
                              : Icon(Icons.favorite_outline),
                        ),
                        title: Text(state.favouriteItemList[index].id),
                      ),
                    );
                  },
                ),
              );
          }

          // return
          // state.favouriteItemList.isEmpty ? Center(child: Text("No data Found"),):
          //  ListView.builder(
          //   itemBuilder: (context, index) {
          //     return ListTile(
          //       title: Text(state.favouriteItemList[index].id),
          //     );
          //   },
          // );
        },
      ),
    );
  }
}
