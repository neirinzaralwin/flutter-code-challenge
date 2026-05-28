# Solution — Nei Rin Zara Lwin

## Time spent

~1 hour

## Tasks completed

- A1: Implemented Home search and category filtering in `HomeScreenController` so filtering is case-insensitive by offer title/store name and works together with selected category.
- A2: Built full offer details flow with `OfferDetailsScreenController`, new `OfferDetailsScreenBindings`, and route binding; added detailed UI, quantity stepper (1..quantity left), and add-to-bag action with success snackbar.
- A3: Wired pull-to-refresh on Home offer list using `RefreshIndicator` and `controller.onRefresh`.
- A4: Added empty state on Home using `empty_offers`.tr when no offers match current search/filter.
- S1: Added `test/cart_service_test.dart` unit tests to verify `CartService.cartTotal` uses discounted prices, sums multiple cart items, and caps repeated adds by stock.
- Extra: Added quantity stock-cap handling in `CartRepo` so repeated adds and direct quantity updates cannot exceed `quantityLeft`.
- Extra: Improved UX by disabling quantity stepper controls at min/max on offer details and cart screens, and polishing Home loading/empty states.

## Bugs fixed

- B1: CO2 always showed 0 because `OfferModel.fromJson` read `co2_saved_kg` instead of the actual payload key `co2_kg`; updated parsing key to `co2_kg`.
- B2: Favorite icon did not update immediately because Home list state was never updated after persisting favorite; after toggling in repo, controller now updates matching offer in `_offers` reactively.
- B3: Cart total used original prices because `CartService.cartTotal` multiplied `originalPrice`; changed calculation to use `discountedPrice`.

## AI tools used

- Normally I use Claude Code for thinking, Cursor pro for implmenting, since the project is too small I only used cursor with some visualization.
- Example prompts:
  - "To solve problem A1-A4, give me the plan based on existing architecture."
  - (I restrict existing architecture not to get broken)
  - "Add unit tests for cart total and stock cap handling"
- Manual verification:
  - Reviewed data flow from repo -> model -> controller -> UI for each task/bug.
  - Ran `flutter analyze` and `flutter test test/cart_service_test.dart`.

## If I had more time

- Add Home filtering unit tests (search + category combinations).
- Add integration tests for add-to-bag flow and cart badge updates.

# Solution — Neirin Zaralwin

## Time spent

~3.5 hours

## Tasks completed

- A1: Implemented Home search and category filtering in `HomeScreenController` so filtering is case-insensitive by offer title/store name and works together with selected category.
- A2: Built full offer details flow with `OfferDetailsScreenController`, new `OfferDetailsScreenBindings`, and route binding; added detailed UI, quantity stepper (1..quantity left), and add-to-bag action with success snackbar.
- A3: Wired pull-to-refresh on Home offer list using `RefreshIndicator` and `controller.onRefresh`.
- A4: Added empty state on Home using `empty_offers`.tr when no offers match current search/filter.
- S1: Added `test/cart_service_test.dart` unit tests to verify `CartService.cartTotal` uses discounted prices and correctly sums multiple cart items.

## Bugs fixed

- B1: CO2 always showed 0 because `OfferModel.fromJson` read `co2_saved_kg` instead of the actual payload key `co2_kg`; updated parsing key to `co2_kg`.
- B2: Favorite icon did not update immediately because Home list state was never updated after persisting favorite; after toggling in repo, controller now updates matching offer in `_offers` reactively.
- B3: Cart total used original prices because `CartService.cartTotal` multiplied `originalPrice`; changed calculation to use `discountedPrice`.

## AI tools used

- Cursor agent (Codex) to navigate files, implement controller/screen/binding changes, and keep GetX architecture consistent.
- Example prompts:
  - "Solve tasks A1-A4 in order and keep logic in controller"
  - "Visualize to me for the existing architecture, what are missing"
  - "I have to do unit test for cart"
- Manual verification:
  - Reviewed data flow from repo -> model -> controller -> UI for each task/bug.
  - Read test file

## AI tools used

- Add more features in cart
- fix bottom navigation style
- image slider in offer detail
- Extract features to generate in claude design , add documentation on architecture overview, add coding rules,
