# api_call

A beginner-friendly Flutter **UI-only** task app for teaching. There is no API, no
state management and no validation: every screen is a simple `const StatelessWidget`,
and GetX is used only for navigation (`Get.to`, `Get.off`, `Get.offAll`, `Get.back`),
`Get.snackbar` and `Get.dialog`.

## Screen flow

Signup -> OTP Verify -> Login -> Home (task list) -> Create Task / Edit Task / Delete dialog

## Structure

    lib/
    ├── main.dart                     GetMaterialApp + app theme, starts on SignupScreen
    ├── models/task_model.dart        Task class + dummyTasks list
    ├── widgets/auth_header.dart      shared icon + title + subtitle for auth screens
    └── features/
        ├── auth/   signup_screen.dart, otp_screen.dart, login_screen.dart
        └── task/   home_screen.dart, create_task_screen.dart, edit_task_screen.dart

## Notes

- All styling (seed color, rounded inputs and buttons) is in `_buildTheme()` in
  `main.dart`; change `seedColor` to recolor the whole app.
- Buttons only navigate and show snackbars. The task list always shows `dummyTasks`.
- GetX (`get` 4.7.3) is built on `package:flutter/material.dart`, which Flutter 3.47+
  deprecates in favour of `package:material_ui`. Screens must import
  `flutter/material.dart`: `material_ui` widgets inside `GetMaterialApp` crash at
  runtime ("No MaterialLocalizations found"). `flutter analyze` therefore shows
  `deprecated_member_use` infos.
- The INTERNET permission is still in `AndroidManifest.xml`, ready for when an API is added.

## Next steps (ideas for students)

- Add form validation.
- Keep tasks in a GetX controller (`.obs` list + `Obx`) so create/edit/delete change the list.
- Replace `dummyTasks` with a real REST API.

## Run

    flutter pub get
    flutter run
