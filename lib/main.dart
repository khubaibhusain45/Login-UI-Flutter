import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Flutter App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.deepPurple,
      ),
      home: const HomeScreen(),
    );
  }
}

var email = TextEditingController();
var password = TextEditingController();

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Welcome to Login Page',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Center(
        child: Container(
          height: 390,
          width: 450,
          margin: EdgeInsets.all(12),
          child: Card(
            elevation: 6,
            color: Colors.transparent,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Container(height: 20),
                Container(
                  width: 300,
                  child: TextField(
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.white, width: 4),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      labelText: "Enter Email",
                      labelStyle: TextStyle(color: Colors.white),
                      suffixIconColor: Colors.white,
                      suffixIcon: Icon(Icons.email),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    controller: email,
                  ),
                ),
                Container(height: 20),
                Container(
                  width: 300,
                  child: TextField(
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.white, width: 4),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      labelText: "Password",
                      labelStyle: TextStyle(color: Colors.white),
                      suffixIconColor: Colors.white,
                      suffixIcon: Icon(Icons.password),
                    ),
                    obscuringCharacter: '*',
                    obscureText: true,
                    controller: password,
                  ),
                ),
                Container(height: 8),
                Padding(
                  padding: const EdgeInsets.only(left: 200),
                  child: InkWell(
                    child: Text(
                      "Forgot Password?",
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                    onTap: () {},
                  ),
                ),
                Container(height: 18),
                Container(
                  width: 300,
                  child: ElevatedButton(
                    onPressed: () {
                      String mail = email.text.toString();
                      String pass = password.text.toString();

                      print("Email: $mail , Password: $pass");
                    },
                    child: Text("Login Now"),
                  ),
                ),
                Container(height: 9),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(fontSize: 13, color: Colors.white),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: InkWell(
                        child: Text(
                          "Sign Up Here",
                          style: TextStyle(fontSize: 13, color: Colors.white),
                        ),
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
