import 'package:flutter/material.dart';
import 'package:pertemuan8/themeprovider.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final providerTema = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Pengaturan Tema'), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Data Mode'),
            Switch(
              value: providerTema.isDarkMode,
              onChanged: (value) {
                final provider = Provider.of<ThemeProvider>(context,listen: false,);
                provider.toggleTheme(value);
              },
            ),
          ],
        ),
      ),
    );
  }
}
