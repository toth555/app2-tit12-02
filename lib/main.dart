import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Social Profile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Narxngkxrn_'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 2. ส่วนหัวโปรไฟล์ รูปซ้าย สถิติ 3 ช่องขวา
            Row(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('assete/1000079872.jpeg'),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatColumn('67', 'โพสต์'),
                      _buildStatColumn('67', 'ผู้ติดตาม'),
                      _buildStatColumn('67', 'กำลังติดตาม'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),


            // 3. ชื่อและแคปชัน ข้อความชิดซ้าย
            const Text(
              'ณรงค์กร พิมศรีวิลัย',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 3),
            const Text('I LOVE jessada'),
            const Text('หลงไหลในการเป็นเกย์'),
            const SizedBox(height: 16),


            // 4. ปุ่ม และปุ่มมีเส้นขอบ แบ่งครึ่งเท่ากัน
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () {},
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('ติดตาม'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue,
                      side: const BorderSide(color: Colors.blue),
                    ),
                    child: const Text('ข้อความ'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),


            // 5. แถบไอคอน ไอคอนกริด และบุคคล
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.grid_on),
                Icon(Icons.person_pin),
              ],
            ),
            const Divider(height: 20),


            // 6. แกลเลอรีภาพ ภาพ 3 คอลัมน์จากอินเทอร์เน็ต
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              children: List.generate(3, (index) {
                return Image.network(
                  'https://picsum.photos/seed/img$index/200/200',
                  fit: BoxFit.cover,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
//ปรับขนาดตัวหนังสือ
  Column _buildStatColumn(String count, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          count,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}