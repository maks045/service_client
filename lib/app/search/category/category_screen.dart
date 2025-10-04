import 'package:flutter/material.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 54,
        flexibleSpace: Image.asset('assets/images/logo.png', fit: BoxFit.cover),
      ),
      body: ListView(
        padding: EdgeInsets.all(8),
        children: [
          ExpansionTile(title: Text('Категории'), trailing: Icon(Icons.close)),
          ExpansionTile(
            leading: Image.asset('assets/images/cat_img.png', width: 24),
            title: Text('Основные материалы'),
            trailing: Icon(Icons.keyboard_arrow_down),
            children: [
              ListTile(title: Text('Цемент, гипс, песок, гравий')),
              ListTile(title: Text('Кирпич, блоки, плиты')),
              ListTile(title: Text('Арматура, металлические профили')),
            ],
          ),
          ExpansionTile(
            leading: Image.asset('assets/images/cat_img2.png', width: 24),
            title: Text('Отделочные материалы'),
            trailing: Icon(Icons.keyboard_arrow_down),
          ),
          ExpansionTile(
            leading: Image.asset('assets/images/cat_img3.png', width: 24),
            title: Text('Древесина и пиломатериалы'),
            trailing: Icon(Icons.keyboard_arrow_down),
          ),
          ExpansionTile(
            leading: Image.asset('assets/images/cat_img4.png', width: 24),
            title: Text('Двери и окна'),
            trailing: Icon(Icons.keyboard_arrow_down),
          ),
          ExpansionTile(
            leading: Image.asset('assets/images/cat_img5.png', width: 24),
            title: Text('Сантехника и трубы'),
            trailing: Icon(Icons.keyboard_arrow_down),
          ),
          ExpansionTile(
            leading: Image.asset('assets/images/cat_img6.png', width: 24),
            title: Text('Электрика и освещение'),
            trailing: Icon(Icons.keyboard_arrow_down),
          ),
          ExpansionTile(
            leading: Image.asset('assets/images/cat_img7.png', width: 24),
            title: Text('Металлические изделия'),
            trailing: Icon(Icons.keyboard_arrow_down),
          ),
          ExpansionTile(
            leading: Image.asset('assets/images/cat_img8.png', width: 24),
            title: Text('Крепежные изделия'),
            trailing: Icon(Icons.keyboard_arrow_down),
          ),
        ],
      ),
    );
  }
}
