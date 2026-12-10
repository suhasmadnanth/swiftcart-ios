

# Product Requirements Document – SwiftCart

## Objective
Build a native iOS e-commerce product catalog.

## Target Platform
iOS

## Functional Requirements

1. Display products from DummyJSON API.
2. Load 10 products initially.
3. Load the next 10 products on reaching
   the bottom of the list.
4. Prevent duplicate pagination requests.
5. Navigate to product details on selection.
6. Display product images and descriptions.
7. Display price, rating and category.
8. Provide loading indicators.
9. Provide error messages and retry support.

## Non-Functional Requirements

1. Use SwiftUI.
2. Follow MVVM architecture.
3. Implement generic networking.
4. Use async/await.
5. Handle network errors.
6. Write unit tests.
7. Keep components reusable.

## Out of Scope

- Authentication
- Shopping cart
- Payment gateway
- Order management
- Backend development
