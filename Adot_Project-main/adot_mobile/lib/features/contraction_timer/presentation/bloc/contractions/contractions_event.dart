part of 'contractions_bloc.dart';

@immutable
sealed class ContractionsEvent {}

class InitalizeContractionsEvent extends ContractionsEvent {}
class StartContractionsTimerEvent extends ContractionsEvent {}
