import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('หน้าแรก'),
          leading: Icon(Icons.home),
          actions: [
            Icon(Icons.notification_add),
            Icon(Icons.menu)
          ],
        ),
        body: Column(
          children: [
            Text("aiwukaajom"),
            Text("เสี่ยอู๋จู๋เล็ก"),
            Text("อมกะอู๋",style: TextStyle(
              color: Colors.pink,
              backgroundColor: Colors.yellow[300],
              fontSize: 40,
              fontWeight: FontWeight.w900,

            ),
            ),
            Row(
              children: [
                Icon(Icons.sunny,
                  color: Colors.deepOrange,
                  size: 200,
                ),
                Icon(Icons.monetization_on),
                Icon(Icons.cloud)
              ],
            ),
            Row(
                children: [
                  Image.asset(
                    "assets/images.jpeg",
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                  ClipOval(
                      child: Image.network(
                          "https://discovery.snding.com/content/dam/image"
                      )
                  )
                ]
            )
          ],
        )
    );
  }
}