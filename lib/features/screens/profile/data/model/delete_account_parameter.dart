class DeleteAccountParameter {
  final String password;

  const DeleteAccountParameter(this.password);

  /// Serializes the delete account request payload.
  Map<String, dynamic> toJson() => {'password': password};
}