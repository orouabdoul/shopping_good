# Shopping Good — Flutter e-commerce app (MVP)

A mobile shop for electronics (headphones, watches, laptops, TVs) built with Flutter and Firebase: customers browse and pay by card, and an admin space lets the shop owner add products and follow orders. I designed the screens in Figma and developed the app.

<p align="center">
  <img src="https://amadouissiaka.vercel.app/screens/content/ecommerce-1.png" width="180" alt="Onboarding" />
  <img src="https://amadouissiaka.vercel.app/screens/content/ecommerce-3.png" width="180" alt="Home and categories" />
  <img src="https://amadouissiaka.vercel.app/screens/content/ecommerce-4.png" width="180" alt="Product page" />
  <img src="https://amadouissiaka.vercel.app/screens/content/ecommerce-5.png" width="180" alt="Card payment with Stripe" />
  <img src="https://amadouissiaka.vercel.app/screens/content/ecommerce-6.png" width="180" alt="Current orders" />
</p>

## Features

**Customer app**
- Onboarding, sign up and login (Firebase Authentication)
- Home with categories, product search and product pages
- Card payment with Stripe (test mode)
- Orders list with delivery status, profile, log out and account deletion

**Admin space**
- Admin login
- Add a product with its photo (uploaded to Firebase Storage)
- See all orders and mark them as delivered

## Tech stack

| Area | Tools |
|---|---|
| App | Flutter · Dart |
| Backend | Firebase Authentication · Cloud Firestore · Firebase Storage |
| Payments | Stripe (`flutter_stripe`) |
| Other | Shared Preferences, image picker, curved bottom navigation |

## Project structure

```
lib/
  pages/      customer screens: onboarding, login, home, category, product, orders, profile
  admin/      admin screens: login, add product, all orders
  services/   Firebase auth, Firestore queries, local storage
  widget/     shared styles
```

## Run it locally

```bash
flutter pub get
flutter run
```

You need your own Firebase project (`google-services.json`) and Stripe test keys.

## Known limits of this MVP

- The Stripe payment intent is created from the app. In production, this call must move to a backend (for example a Cloud Function), so the secret key never ships with the app.
- Search matches on the first letter of the product name.

## More

Case study: [amadouissiaka.vercel.app](https://amadouissiaka.vercel.app/realisations/ecommerce-app)
