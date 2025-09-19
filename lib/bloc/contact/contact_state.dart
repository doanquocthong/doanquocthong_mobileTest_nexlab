import 'package:equatable/equatable.dart';

class ContactsState extends Equatable {
  final bool loading;
  final List<Map<String, dynamic>> contacts;
  final String error;

  const ContactsState({
    this.loading = false,
    this.contacts = const [],
    this.error = ''
  });

  ContactsState copyWith({
    bool? loading,
    List<Map<String, dynamic>>? contacts,
    String? error
  }) {
    return ContactsState(
      loading: loading ?? this.loading,
      contacts: contacts ?? this.contacts,
      error: error ?? this.error
    );
  }

  @override
  List<Object?> get props => [loading, contacts, error];
}