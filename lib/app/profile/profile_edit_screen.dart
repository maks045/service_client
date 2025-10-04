import 'package:flutter/material.dart';

class ProfileEditScreen extends StatelessWidget {
  const ProfileEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Редактировать профиль")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
            const SizedBox(height: 8),
            const Text(
              "Иван Иванов",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Редактировать профиль"),
            ),
            const SizedBox(height: 16),

            // Личные данные
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Личные данные",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text("+7 123 456-78-90"),
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text("example@mail.com"),
            ),

            const Divider(),

            // Адреса
            const ListTile(
              title: Text("Адреса"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),

            const ListTile(
              title: Text("Сменить пароль"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),

            const Divider(),

            // Мои заказы
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Мои заказы",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const ListTile(
              title: Text("История заказов"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),
            const ListTile(
              title: Text("Избранное"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ],
        ),
      ),
    );
  }
}
