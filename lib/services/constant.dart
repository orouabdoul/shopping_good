// ─────────────────────────────────────────────────────────────────────
// STRIPE KEYS — NOT IN THIS REPOSITORY (security)
//
// API keys are personal and secret, so they are never written in the code.
// To run the app, use YOUR OWN Stripe account:
//
//   1. Create a Stripe account: https://dashboard.stripe.com/register
//   2. Copy env.example.json to env.json (env.json is ignored by Git)
//   3. In env.json, replace PUT_YOUR_STRIPE_PUBLISHABLE_KEY_HERE with your
//      publishable key (pk_test_...) and set the URL of your payment server
//   4. Run: flutter run --dart-define-from-file=env.json
//
// The SECRET key (sk_test_...) never goes in the app: it stays on the
// payment server only (see server/.env.example and server/README.md).
// ─────────────────────────────────────────────────────────────────────
const String publishablekey = String.fromEnvironment('STRIPE_PUBLISHABLE_KEY');
const String paymentApiUrl = String.fromEnvironment('PAYMENT_API_URL');
