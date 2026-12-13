part of 'account_bloc.dart';

@immutable
sealed class AccountState {}

final class AccountInitial extends AccountState {}

final class AccountDeleting extends AccountState {}

final class AccountDeleted extends AccountState {}

final class AccountDeletionFailed extends AccountState {}

final class AccountLoggingOut extends AccountState {}

final class AccountLoggedOut extends AccountState {}

final class AccountLoggingOutFailed extends AccountState {}
