part of 'news_cubit.dart';

@immutable
sealed class NewsState {}

final class NewsInitial extends NewsState {}

final class GetNewsLoadingState extends NewsState {}
final class GetNewsSuccessState extends NewsState {}
final class GetNewsErrorState extends NewsState {}
