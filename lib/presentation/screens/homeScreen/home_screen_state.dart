import 'package:room_service_app/data/models/ticket_model.dart';

abstract class HomeScreenState {}

class InitialHomeScreenState extends HomeScreenState {}

class LoadingHomeScreenState extends HomeScreenState {}

class LoadedHomeScreenState extends HomeScreenState {
  final List<TicketModel> tickets;

  LoadedHomeScreenState(this.tickets);
}

class ErrorHomeScreenState extends HomeScreenState {
  final String errorMessage;

  ErrorHomeScreenState(this.errorMessage);
}
