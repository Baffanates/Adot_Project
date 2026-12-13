part of 'account_bloc.dart';

@immutable
sealed class AccountEvent {}

class DeleteAccountEvent extends AccountEvent {}
class LogOutAccountEvent extends AccountEvent {}
