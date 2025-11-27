import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
   TextEditingController usernameController = TextEditingController();
   TextEditingController passwordController = TextEditingController();
   bool isLoading = false;

  //  function proses login ke API
  Future<void> cekLogin() async {
    // rubah kondisi isloading
    setState(() {
      isLoading = true;
    });

    // proses request ke API
    Map<String, dynamic> dataUser = {
      "username": usernameController.text,
      "password": passwordController.text,
    };
    var uri = Uri.parse("https://fakestoreapi.com/auth/login");
    try {
      var respon = await http.post(uri, body: dataUser);
      if (respon.statusCode == 201) {
        Navigator.pushReplacementNamed(context, "/product");
      } else {
        throw Exception("Username dan password salah");
      }
    } catch (e) {
      // munculkan snackbar
      ScaffoldMessenger.of(
        context
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              Text("SELAMAT DATANG", style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(height: 40),
            TextFormField(
              controller: usernameController,
              decoration: InputDecoration(
                hintText: "Masukkan Username"
              ),
            ),
            TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                hintText: "Masukkan Pasword",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                )
                ),
              ),
              
              SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: isLoading ? null :cekLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: isLoading ? CircularProgressIndicator(
                    color: Colors.white,
                  ) : Text("Masuk"),
                ),
              ),
            ],  
          ),
        ),
      ),
    );
  }
}