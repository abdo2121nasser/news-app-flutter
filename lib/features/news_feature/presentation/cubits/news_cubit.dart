import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:p_132/features/news_feature/data/models/news_model.dart';
import 'package:p_132/features/news_feature/data/repos/news_repo.dart';

part 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(NewsInitial());

  static NewsCubit get(context) => BlocProvider.of(context);
  List<NewsModel> newsItems = [];

  getTopHeadLines() async {
    newsItems.clear();
    emit(GetNewsLoadingState());
    var items = await NewsRepo.getTopLines();
    if (items != null) {
      newsItems.addAll(items);
      emit(GetNewsSuccessState());
    } else {
      emit(GetNewsErrorState());
    }
  }
  getEveryThing() async {
    newsItems.clear();
    emit(GetNewsLoadingState());
    var items = await NewsRepo.everyThing();
    if (items != null) {
      newsItems.addAll(items);
      emit(GetNewsSuccessState());
    } else {
      emit(GetNewsErrorState());
    }
  }
}
