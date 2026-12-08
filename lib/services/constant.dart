// Stripe keys are never written in the code.
//
// The publishable key and the payment server URL are passed at build time:
//   flutter run --dart-define-from-file=env.json
// (copy env.example.json to env.json; env.json is ignored by Git)
//
// The secret key lives only on the payment server (see server/README.md),
// never in the app.
const String publishablekey = String.fromEnvironment('STRIPE_PUBLISHABLE_KEY');
const String paymentApiUrl = String.fromEnvironment('PAYMENT_API_URL');
