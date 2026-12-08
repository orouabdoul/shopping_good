# Payment server

The Flutter app never holds the Stripe secret key. When a customer pays, the app asks this server to create a PaymentIntent; the server calls Stripe with the secret key and sends back only the `client_secret`, which the app uses to show the Stripe payment sheet.

```
Flutter app ──(amount, currency)──▶ Laravel server (STRIPE_SECRET in .env)
                                     │  POST https://api.stripe.com/v1/payment_intents
Flutter app ◀──(client_secret)──────┘
Flutter app ── shows the payment sheet with the publishable key
```

## Set up in a Laravel project

1. Copy `PaymentIntentController.php` to `app/Http/Controllers/`.
2. Add the route in `routes/api.php`:

   ```php
   use App\Http\Controllers\PaymentIntentController;

   Route::post('/payment-intent', [PaymentIntentController::class, 'store'])
       ->middleware('throttle:20,1');
   ```

3. Add the key to `config/services.php`:

   ```php
   'stripe' => [
       'secret' => env('STRIPE_SECRET'),
   ],
   ```

4. Put your secret key in the server's `.env` (never commit this file):

   ```
   STRIPE_SECRET=sk_test_...
   ```

## Connect the app

Copy `env.example.json` to `env.json` at the root of the Flutter project, fill in your publishable key and the server URL, then run:

```bash
flutter run --dart-define-from-file=env.json
```

## Going further

In production, the server should compute the price from the product ID stored in Firestore instead of trusting the amount sent by the app, and confirm orders through a Stripe webhook.
