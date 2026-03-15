# ShopMini - E-Commerce Mini App

A simple Flutter application built for an interview assignment, using the FakeStore API.

## 1. Framework Choice & Reasoning
For this project, I chose **Flutter** as the core framework.
- **Efficiency**: Allows building high-performance, natively compiled applications for iOS and Android from a single codebase.
- **State Management**: Integrated with **Riverpod** for superior reactivity and declarative state handling compared to traditional `setState`.

- **Ecosystem**: Leveraged best-in-class packages like `http` for networking and `cached_network_image` for performance optimization.

## 2. How to Run the App from Scratch
Follow these steps to get the app running on your machine:

1. **Prerequisites**: Ensure you have the Flutter SDK installed and a connected device (emulator or physical phone).
2. **Clone/Download**: Extract the project folder.
3. **Install Dependencies**:
   ```bash
   flutter pub get
   ```
4. **Launch the App**:
   ```bash
   flutter run
   ```

## 3. Known Limitations
- **No Persistence**: Cart data is stored in memory; it will be cleared if the app is restarted.
- **Basic Checkout**: The checkout process is a simulation and does not process real payments or integrate with a payment gateway.
- **Limited Offline Support**: The app requires an active internet connection to fetch products; it does not currently cache product data for offline browsing.

## 4. Future Improvements
With more time, I would implement the following enhancements:
- **Local Storage**: Use `Hive` or `Shared preferences` to persist the cart and user settings across app restarts.
- **Search & Filter**: Add a search bar and category filtering to help users find products faster.
- **Comprehensive Testing**: Add unit tests for the Repository layer and Widget tests for the core UI components.
- **User Authentication**: Implement a simple login/signup flow to personalize the experience.
- **Animation Enhancements**: Add custom Hero transitions and shimmer effects during image loading to improve visual polish.
