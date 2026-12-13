part of 'pregnancy_data_bloc.dart';

@immutable
sealed class PregnancyDataEvent {}

class GetPregnancyDataEvent implements PregnancyDataEvent {}
