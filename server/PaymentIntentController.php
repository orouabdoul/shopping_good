<?php

namespace App\Http\Controllers;

use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;

/**
 * Creates a Stripe PaymentIntent for the Flutter app.
 *
 * The Stripe secret key stays on this server (STRIPE_SECRET in .env).
 * The app only receives the client_secret of the PaymentIntent,
 * which it needs to show the payment sheet.
 */
class PaymentIntentController extends Controller
{
    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'amount'   => ['required', 'integer', 'min:50', 'max:100000000'], // in cents
            'currency' => ['required', 'string', 'size:3'],
        ]);

        $response = Http::asForm()
            ->withToken(config('services.stripe.secret'))
            ->post('https://api.stripe.com/v1/payment_intents', [
                'amount'                 => $data['amount'],
                'currency'               => strtolower($data['currency']),
                'payment_method_types[]' => 'card',
            ]);

        if ($response->failed()) {
            return response()->json(['message' => 'Payment could not be created.'], 502);
        }

        return response()->json([
            'client_secret' => $response->json('client_secret'),
        ]);
    }
}
