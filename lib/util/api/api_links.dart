class ApiLinks {
  /// Serve the API from the in-app demo backend (the original server is
  /// offline). Turn it off with `--dart-define=USE_MOCK_API=false` to talk to
  /// a real server, for example the one in `backend/`.
  static const bool useMockApi = bool.fromEnvironment(
    'USE_MOCK_API',
    defaultValue: true,
  );

  /// Address of the API when [useMockApi] is off, e.g.
  /// `--dart-define=API_BASE_URL=http://192.168.1.10:8080/api`.
  static const domainLink = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://librarymq.herokuapp.com/api',
  );

  static const loginLink = '/auth/login';
  static const registerLink = '/auth/register';
  static const authorsLink = '/authors';
  static const booksLink = '/books';
  static const librariesLink = '/libraries';
  static const allReviewsLink = '/reviews';
  static const bookshelfBooksLink = '/bookings';
}
