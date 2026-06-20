# task_trakcker_app

Task Tracker App Test

## Getting Started

# README.md

# Task Tracker App

Task Tracker App adalah aplikasi Flutter sederhana untuk mengelola daftar tugas (Task Management) yang dibuat sebagai implementasi Technical Test Flutter.

Aplikasi ini memungkinkan pengguna untuk:

* Melihat daftar task dari API
* Menambahkan task baru
* Melihat detail task
* Mengubah status task (Done / Pending)
* Menangani loading state, error state, dan empty state

---

# Tech Stack

## Frontend

* Flutter
* GetX
* Dio

## API

Menggunakan public REST API:

[JSONPlaceholder](https://jsonplaceholder.typicode.com?utm_source=chatgpt.com)

Endpoint yang digunakan:

```http
GET    /todos
GET    /todos/{id}
POST   /todos
PATCH  /todos/{id}
```

---

# Cara Menjalankan Project

## 1. Clone Repository

```bash
git clone https://github.com/username/task-tracker-app.git
```

Masuk ke folder project:

```bash
cd task-tracker-app
```

---

## 2. Install Dependency

```bash
flutter pub get
```

---

## 3. Jalankan Project

Pastikan emulator atau device sudah aktif.

```bash
flutter run
```

Untuk melihat daftar device:

```bash
flutter devices
```

Menjalankan pada device tertentu:

```bash
flutter run -d emulator-5554
```

---

## 4. Build APK

```bash
flutter build apk --release
```

APK akan tersedia pada:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

# Struktur Project

```text
lib/
│
├── core/
│   ├── constants/
│   │   └── api_constants.dart
│   │
│   ├── network/
│   │   └── dio_client.dart
│   │
│   └── widgets/
│       ├── loading_widget.dart
│       ├── empty_widget.dart
│       └── app_error_widget.dart
│
├── data/
│   ├── datasource/
│   │   └── task_remote_datasource.dart
│   │
│   ├── models/
│   │   └── task_model.dart
│   │
│   └── repository/
│       └── task_repository.dart
│
├── presentation/
│   ├── bindings/
│   │   └── task_binding.dart
│   │
│   ├── controllers/
│   │   └── task_controller.dart
│   │
│   ├── pages/
│   │   ├── task_list_page.dart
│   │   ├── add_task_page.dart
│   │   └── task_detail_page.dart
│   │
│   └── widgets/
│       └── task_card.dart
│
├── routes/
│   ├── app_pages.dart
│   └── app_routes.dart
│
└── main.dart
```

---

# Architecture Explanation

Project ini menggunakan pendekatan **Layered Architecture**.

```text
UI (Pages)
    ↓
Controller (GetX)
    ↓
Repository
    ↓
Datasource
    ↓
API (Dio)
```

## Presentation Layer

Berisi:

* Pages
* Widgets
* Controllers
* Bindings

Tanggung jawab:

* Menampilkan UI
* Mengelola interaksi user
* Menampilkan loading, error, dan data

Contoh:

```text
TaskListPage
AddTaskPage
TaskDetailPage
```

---

## Controller Layer

Menggunakan GetX Controller.

Tanggung jawab:

* Mengelola state
* Memanggil repository
* Menghubungkan UI dengan data

Contoh:

```dart
controller.fetchTasks();
controller.addTask();
controller.toggleStatus();
```

---

## Repository Layer

Repository bertindak sebagai abstraction layer antara controller dan datasource.

Keuntungan:

* Memudahkan testing
* Memudahkan penggantian sumber data
* Mengurangi ketergantungan antar layer

Contoh:

```dart
repository.getTasks();
repository.createTask();
```

---

## Data Source Layer

Bertanggung jawab melakukan komunikasi langsung ke API menggunakan Dio.

Contoh:

```dart
dio.get('/todos');
dio.post('/todos');
dio.patch('/todos/1');
```

---

# State Management Explanation

Project ini menggunakan **GetX State Management**.

## Alasan Memilih GetX

### 1. Boilerplate Lebih Sedikit

GetX memungkinkan implementasi state management yang sederhana tanpa banyak file tambahan.

Contoh:

```dart
final tasks = <TaskModel>[].obs;
```

UI akan otomatis melakukan update ketika data berubah.

---

### 2. Reactive Programming

Menggunakan Observable:

```dart
RxList<TaskModel>
RxBool
RxString
```

Contoh:

```dart
final isLoading = false.obs;
```

Kemudian di UI:

```dart
Obx(() {
  return Text(
    controller.title.value,
  );
});
```

---

### 3. Dependency Injection

GetX menyediakan Dependency Injection bawaan.

Contoh:

```dart
Get.lazyPut<TaskController>(
  () => TaskController(
    Get.find<TaskRepository>(),
  ),
);
```

Keuntungan:

* Mengurangi object creation manual
* Mempermudah maintenance

---

### 4. Route Management

GetX menyediakan routing tanpa context.

Contoh:

```dart
Get.toNamed(
  AppRoutes.TASK_DETAIL,
);
```

Mengirim data:

```dart
Get.toNamed(
  AppRoutes.TASK_DETAIL,
  arguments: task,
);
```

Menerima data:

```dart
final task = Get.arguments;
```

---

# Alasan Memilih Pendekatan Ini

Tujuan utama implementasi ini adalah membangun aplikasi yang:

* Mudah dipahami
* Mudah dikembangkan
* Mudah di-maintain
* Mudah di-test

---

## Mengapa Tidak Menaruh Semua Logic di UI?

Pendekatan tersebut mungkin lebih cepat pada aplikasi kecil, tetapi akan sulit dipelihara ketika jumlah fitur bertambah.

Contoh masalah:

* UI menjadi sangat panjang
* Sulit melakukan testing
* Sulit melakukan debugging

Karena itu logic dipindahkan ke Controller dan Repository.

---

## Mengapa Menggunakan Repository Pattern?

Repository Pattern membuat aplikasi tidak bergantung langsung pada sumber data tertentu.

Saat ini:

```text
Repository
    ↓
REST API
```

Di masa depan dapat berubah menjadi:

```text
Repository
    ↓
REST API
    ↓
Local Database
    ↓
Cache
```

Tanpa perlu mengubah UI.

---

## Mengapa Menggunakan Dio?

Dio dipilih karena memiliki fitur yang lebih lengkap dibanding package `http`.

Fitur yang digunakan:

* Base URL
* Timeout
* Interceptor
* Request Logging
* Error Handling

Contoh:

```dart
LogInterceptor(
  requestBody: true,
  responseBody: true,
)
```

---

# Error Handling

Aplikasi menangani beberapa kondisi:

## Loading State

```text
CircularProgressIndicator
```

Ditampilkan ketika request API sedang berjalan.

---

## Empty State

```text
No Task Available
```

Ditampilkan ketika data kosong.

---

## Error State

```text
Failed Load Tasks
```

Ditampilkan ketika request API gagal.

---

# Future Improvements

Beberapa pengembangan yang dapat ditambahkan:

* Local Cache menggunakan GetStorage
* Offline Support
* Unit Testing
* Widget Testing
* Pagination
* Search Task
* Filter Task
* Dark Mode
* CI/CD Pipeline
* Dockerized Backend
* Golang Backend Implementation

---

# Screenshot

Tambahkan screenshot aplikasi pada folder:

```text
screenshots/
```

Contoh:

```markdown
![Task List](screenshots/task_list.png)

![Add Task](screenshots/add_task.png)

![Task Detail](screenshots/task_detail.png)
```

---

# Author

Technical Test Submission – Task Tracker App

Flutter + GetX + Dio + Layered Architecture.
