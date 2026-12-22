# ✅ To-Do Flutter App

A clean and simple To-Do mobile application built with Flutter & Dart, designed to help you organize your day: create tasks, color-code them, follow their status, and keep everything saved locally on your device.

## ✨ Features

### 👤 Profile Setup
- Create your profile on first launch
- Name validation
- Pick a profile picture from camera or gallery

### 🏠 Home
- View all your tasks in one list
- Task counters: total, done and pending
- Color-coded task cards with status labels

### ➕ Add Task
- Add a task title and description
- Choose a status: pending, in progress or done
- Pick a color for the task
- Title validation

### 🗂️ Task Management
- Open a task in a quick dialog
- Change task status
- Delete tasks

### 💾 Local Storage
- Tasks are saved on the device with Hive
- Profile setup is shown only on first launch

## 🛠️ Built With
- Flutter & Dart
- Hive CE (local database)
- Flutter ScreenUtil (responsive UI)
- Image Picker (camera and gallery)

## 📱 App Screens

The application includes the following screens:

<p align="center">
  <img width="24%" alt="Create profile screen" src="https://github.com/user-attachments/assets/5c97c728-59ad-445c-baf0-2537541463fd" />
  <img width="24%" alt="Home screen" src="https://github.com/user-attachments/assets/53068259-d45c-4ab4-a1fc-3f9c5b811457" />
  <img width="24%" alt="Add task screen" src="https://github.com/user-attachments/assets/b9f37303-7eb3-4ef9-bf9f-2e7896349706" />
  <img width="24%" alt="Task dialog" src="https://github.com/user-attachments/assets/30f2f9ce-4244-44e3-97e6-4b3e409581ab" />
</p>

## 🚀 Getting Started

```bash
git clone https://github.com/abohanafy7ragab/to-do-app.git
cd to-do-app
flutter pub get
flutter run
```