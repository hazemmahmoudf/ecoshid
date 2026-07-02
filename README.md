# EcoShid 📱

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev/)

**EcoShid** is a modern, high-performance Flutter application designed for advanced device monitoring and management. Built with a focus on scalability, performance, and a premium user experience.

---

## 🚀 Features

- **Real-time Monitoring:** Dynamic gauges and charts for tracking device performance.
- **Smart Device Management:** Comprehensive dashboard for viewing and managing multiple devices.
- **Modern UI/UX:** Responsive design using `flutter_screenutil`, smooth animations with `lottie` and `flutter_animate`.
- **Offline Ready:** Connectivity monitoring and local data persistence.
- **Push Notifications:** Integrated with Firebase Cloud Messaging for real-time alerts.
- **Advanced Networking:** Robust API integration using Retrofit and Dio.

## 🛠️ Tech Stack

- **State Management:** [Bloc (Cubit)](https://pub.dev/packages/flutter_bloc) for predictable state management.
- **Navigation:** [GoRouter](https://pub.dev/packages/go_router) for declarative routing.
- **Dependency Injection:** [GetIt](https://pub.dev/packages/get_it) for service location.
- **UI Components:** 
  - `fl_chart` & `syncfusion_flutter_gauges` for data visualization.
  - `skeletonizer` for elegant loading states.
  - `cached_network_image` for optimized image loading.
- **Code Generation:** `freezed`, `json_serializable`, and `retrofit_generator`.
- **Local Storage:** `shared_preferences` and `flutter_secure_storage`.

## 📁 Project Structure

The project follows **Clean Architecture** principles:

```text
lib/
├── core/              # Global constants, widgets, and utilities
├── feature/           # Feature-based modules
│   ├── home/          # Home dashboard
│   ├── device_details/# Detailed device metrics and controls
│   └── all_devices/   # Device listing and filtering
└── main.dart          # Entry point
```

## ⚙️ Getting Started

### Prerequisites

- Flutter SDK: `^3.10.1`
- Dart SDK

### Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/your-username/ecoshid-mobile.git
    ```
2.  **Navigate to the project directory:**
    ```bash
    cd ecoshid-mobile
    ```
3.  **Install dependencies:**
    ```bash
    flutter pub get
    ```
4.  **Run code generation:**
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    ```
5.  **Run the app:**
    ```bash
    flutter run
    ```

## 📸 Screenshots

| Home Screen | Device Details | Charts |
| :---: | :---: | :---: |
| ![Home](assets/images/screenshot_home.png) | ![Details](assets/images/screenshot_details.png) | ![Charts](assets/images/screenshot_charts.png) |
*(Note: Replace placeholders with actual screenshots)*

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---
<p align="center">Made with ❤️ by the EcoShid Team</p>
