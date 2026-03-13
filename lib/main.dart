import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DigitalCard(),
    );
  }
}

class DigitalCard extends StatelessWidget {
  const DigitalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300], //background au-abu terang
      appBar: AppBar(
        centerTitle: true,
        elevation: 4,
        backgroundColor: const Color.fromARGB(255, 127, 131, 133),
        title: const Text(
          'DIGITAL NAME CARD',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Container(
          width: 329, //Sedikit di perbesar untuk akomodasi
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black26, //warna bayangan
                spreadRadius: 2,
                blurRadius: 8,
                offset: const Offset(0, 4), // Posisi bayangan
              ),
            ],
          ),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(
                  'https://picsum.photos/200/200?random=1',
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Zeily Angelia',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                "Mahasiswa  /  20241220058",
                style: TextStyle(color: Colors.grey),
              ),
              SizedBox(height: 15),
              Divider(),
              SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.email),
                  SizedBox(width: 10),
                  Expanded(child: Text("zeilyangelia@gmail.com")),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.location_on),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "jl. Rembang Pragaan Daya Pragaan Sumenep, Jawa Timur",
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.phone),
                  SizedBox(width: 10),
                  Expanded(child: Text("+62 878-8504-9035")),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
