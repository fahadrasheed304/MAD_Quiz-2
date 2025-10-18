import 'package:flutter/material.dart';

void main() {
  runApp(ProfileApp());
}

class ProfileApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile App',
      home: ProfileScreen(),
    );
  }
}
class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _usernameController = TextEditingController();
  String? _validationMessage;

  @override
  Widget build(BuildContext context) {
    var orientation = MediaQuery.of(context).orientation;
    String orientationText =
    orientation == Orientation.portrait ? "Portrait" : "Landscape";

    return Scaffold(
        appBar: AppBar(
          title: Text("Profile Screen"),
          backgroundColor: Colors.blueAccent,
        ),
        body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/images/profile_pic.jpg'),

                backgroundColor: Colors.blueAccent,
              ),
              SizedBox(height: 16),

              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(color: Colors.black),
                  children: [
                    TextSpan(
                      text: 'Fahad Rasheed\n',
                      style:
                      TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text: 'fahadrasheed@gmail.com',
                      style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                    ),
                  ],
                ),
              ),
                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Followed successfully!')),
                          );
                        },
                        child: Text("Follow"),
                      ),
                      SizedBox(width: 16),
                      TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Message button clicked!')),
                          );
                        },
                        child: Text("Message"),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "Hi! I am a Flutter developer passionate about building modern, responsive, and user-friendly apps.",
                      style: TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 20),

                  TextField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: "Edit Username",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        if (_usernameController.text.isEmpty) {
                          _validationMessage = "Username cannot be empty!";
                        } else {
                          _validationMessage = "Username updated successfully!";
                        }
                      });
                    },
                    child: Text("Save Username"),
                  ),
                  if (_validationMessage != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        _validationMessage!,
                        style: TextStyle(
                          color: _usernameController.text.isEmpty
                              ? Colors.red
                              : Colors.green,
                        ),
                      ),
                    ),
                  SizedBox(height: 30),

                  Text(
                    "Current Orientation: $orientationText",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
        ),
    );
  }
}
