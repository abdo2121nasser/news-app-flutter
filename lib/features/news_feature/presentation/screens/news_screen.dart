import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:p_132/features/news_feature/presentation/cubits/news_cubit.dart';

import '../widgets/news_item_widget.dart';
import '../widgets/news_list_view_widget.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
      NewsCubit()
        ..getTopHeadLines(),
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<NewsCubit, NewsState>(
            builder: (c, state) {
              if(state is GetNewsLoadingState){
                return Center(child: CircularProgressIndicator(),);
              }
              else {
                return RefreshIndicator(
                    onRefresh: () async{
                        await Future.delayed(Duration(seconds: 3)).then((value) async {
                          await NewsCubit.get(c).getEveryThing();
                         },);
                    },
                    child: NewsListViewWidget(items: NewsCubit.get(c).newsItems,));
              }
            },
          ),
        ),
      ),
    );
  }
}


