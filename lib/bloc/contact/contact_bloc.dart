import 'package:doanquocthong_mobiletest_nexlab/bloc/contact/contact_event.dart';
import 'package:doanquocthong_mobiletest_nexlab/bloc/contact/contact_state.dart';
import 'package:doanquocthong_mobiletest_nexlab/data/api_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContactsBloc extends Bloc<ContactsEvent, ContactsState> {
  final ApiService api;

  ContactsBloc(this.api) : super(const ContactsState()) {
    on<LoadContacts>((event, emit) async {
      emit(state.copyWith(loading: true));
      try {
        final list = await api.fetchContacts();
        emit(state.copyWith(loading: false, contacts: list));
      } catch (e) {
        emit(state.copyWith(loading: false, error: e.toString()));
      }
    });
  }
}