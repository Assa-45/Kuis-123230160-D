import 'package:flutter/material.dart';
import 'homepage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});


  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isPasswordVisible = false;
  bool isLoggedIn = false;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/mbg.png', width: 200, height: 200),
                Text("Welcome to MBG Review", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                SizedBox(height: 30),
                TextFormField(
                  controller: _username,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Username tidak boleh kosong'; 
                    }
                    return null; 
                  },
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person, color: const Color.fromARGB(146, 43, 98, 45),), 
                    labelText: 'Username', 
                    border: OutlineInputBorder()),
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: _password,
                  obscureText: !_isPasswordVisible,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Password tidak boleh kosong';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock, color: const Color.fromARGB(146, 43, 98, 45)), 
                    labelText: 'Password', 
                    border: OutlineInputBorder(),
                    suffixIcon: IconButton(onPressed: (){
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    }, icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off, color: const Color.fromARGB(146, 43, 98, 45)))),
                ),
                SizedBox(height: 15),
                ElevatedButton(onPressed: () {
                    String username = _username.text;
                    String password = _password.text;
                    if(_formKey.currentState!.validate()) {
                      if (username == 'Assa' && password == '160') {
                        setState(() {
                          isLoggedIn = true;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Login Berhasil'), backgroundColor: Colors.green),
                        );
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomePage(userValue: _username.text)));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Username/Password Salah'), backgroundColor: Colors.red),
                        );
                      }
                    }
                }, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,        
                  foregroundColor: Colors.white,    
                  minimumSize: Size(double.infinity, 50), 
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5), 
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                ),
                child: Text('Sign In'))
              ],
            ),
          ),
        ),
      ),
    );
  }
}