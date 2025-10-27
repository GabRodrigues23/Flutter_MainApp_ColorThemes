import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/notifier/theme.notifier.dart';
import '../core/theme_colors.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context, listen: false);
    final currentTheme = themeNotifier.currentTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          PopupMenuButton<TypeColors>(
            onSelected: (TypeColors selectedTheme) {
              themeNotifier.setTheme(selectedTheme);
            },
            icon: Icon(
              Icons.palette_outlined,
              color: Theme.of(context).appBarTheme.foregroundColor,
            ),
            itemBuilder: (BuildContext context) {
              return TypeColors.values.map((TypeColors themeType) {
                return PopupMenuItem<TypeColors>(
                  value: themeType,
                  child: Text(
                    themeType.toString().split('.').last,
                    style: TextStyle(
                      fontWeight: themeType == currentTheme
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: ThemeColors.themes[themeType]?.colorScheme.primary,
                    ),
                  ),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 30),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: [
                _ColorChip(label: 'Primary', color: colorScheme.primary),
                _ColorChip(label: 'Secondary', color: colorScheme.secondary),
                _ColorChip(label: 'Surface', color: colorScheme.surface),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _ColorChip extends StatelessWidget {
  final String label;
  final Color color;

  const _ColorChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: color.computeLuminance() > 0.5
              ? Colors.black26
              : Colors.white24,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          // Define a cor do texto para alto contraste com a cor de fundo
          color: color.computeLuminance() > 0.5 ? Colors.black : Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
