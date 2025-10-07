import 'package:flutter/material.dart';
import 'package:food_app/ui/detail_screen/menu_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formkey = GlobalKey<FormState>();
  final _validatekey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final pwController = TextEditingController();
  final eController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: const CircleAvatar(
              backgroundImage: AssetImage('assests/images/burger.jpg.jpg'),
            ),
            bottom: const TabBar(tabs: [
              Tab(
                child: Text('Sign in',
                    style: TextStyle(
                        color: Color(0xffFEC7B4),
                        fontWeight: FontWeight.bold,
                        fontSize: 15)),
              ),
              Tab(
                child: Text('Sign Up',
                    style: TextStyle(
                        color: Color(0xffFEC7B4),
                        fontWeight: FontWeight.bold,
                        fontSize: 15)),
              ),
            ]),
          ),
          body: TabBarView(children: [
            Form(
              key: _formkey,
              child: SingleChildScrollView(
                padding:  EdgeInsets.symmetric(vertical: 60),
                child: Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 50),
                        child: TextFormField(
                            controller: emailController,
                            decoration: InputDecoration(
                                label: const Text('Email Address'),
                                focusColor: Colors.white,
                                suffixIcon: const Icon(Icons.alternate_email_rounded),
                                fillColor: Colors.white54,
                                filled: true,
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(50))),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Enter Email Address';
                              }
                              return null;
                            }),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 50),
                        child: TextFormField(
                            controller: passwordController,
                            obscureText: true,
                            decoration: InputDecoration(
                                label: const Text('Enter Password'),
                                focusColor: Colors.white,
                                suffixIcon: const Icon(Icons.lock_open),
                                fillColor: Colors.white54,
                                filled: true,
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(50))),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Enter password';
                              }
                              return null;
                            }),
                      ),
                      const SizedBox(height: 10),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 25.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              'Forget Password?',
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextButton(
                          onPressed: () {
                            if (_formkey.currentState!.validate()) {
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>menu_screen()));
                            }
                          },
                          child: Container(
                            width: 100,
                            height: 20,
                            child: const Center(
                              child: Text(
                                'Log in',
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            decoration: BoxDecoration(
                                color: const Color(0xffFEC7B4),
                                borderRadius: BorderRadius.circular(50)),
                          )),
                      const SizedBox(height: 5),
                      const Row(
                        children: [
                          Expanded(
                            child: Divider(
                              thickness: 0.5,
                              color: Colors.grey,
                            ),
                          ),
                          Text(
                            'Or Continue With',
                            style: TextStyle(color: Colors.black12),
                          ),
                          Expanded(
                            child: Divider(
                              thickness: 0.5,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.facebook_sharp),
                          SizedBox(height: 10),
                          Icon(Icons.phone)
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text('Do not have an account'),
                          TextButton(
                              onPressed: () {},
                              child: const Text('Sign up')),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Form(
              key: _validatekey,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50),
                  child: Container(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 50),
                          child: TextFormField(
                              controller: nameController,
                              decoration: InputDecoration(
                                  label: const Text('User Name'),
                                  focusColor: Colors.white,
                                  suffixIcon: const Icon(Icons.person),
                                  fillColor: Colors.white54,
                                  filled: true,
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(50))),
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Enter Your Name';
                                }
                                return null;
                              }),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 50),
                          child: TextFormField(
                              controller: eController,
                              decoration: InputDecoration(
                                  label: const Text('Email Address'),
                                  focusColor: Colors.white,
                                  suffixIcon: const Icon(Icons.alternate_email_rounded),
                                  fillColor: Colors.white54,
                                  filled: true,
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(50))),
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Enter Email Address';
                                }
                                return null;
                              }),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 50),
                          child: TextFormField(
                              controller: pwController,
                              obscureText: true,
                              decoration: InputDecoration(
                                  label: const Text('Enter Password'),
                                  focusColor: Colors.white,
                                  suffixIcon: const Icon(Icons.lock_open),
                                  fillColor: Colors.white54,
                                  filled: true,
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(50))),
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Enter password';
                                }
                                return null;
                              }),
                        ),
                        const SizedBox(height: 10),
                        TextButton(onPressed: () {
                          if (_validatekey.currentState!.validate()) {}
                        },
                            child: Container(
                              width: 150,
                              height: 50,
                              child: const Center(
                                  child: Text('Create Account', style: TextStyle(color: Colors.white))),
                              decoration: BoxDecoration(
                                  color: const Color(0xffFEC7B4),
                                  borderRadius: BorderRadius.circular(100)),
                            )),
                        const SizedBox(height: 5),
                        const Row(
                          children: [
                            Expanded(
                              child: Divider(
                                thickness: 0.5,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              'Or Continue with',
                              style: TextStyle(color: Colors.black12),
                            ),
                            Expanded(
                              child: Divider(
                                thickness: 0.5,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.facebook_sharp),
                            SizedBox(height: 10),
                            Icon(Icons.phone)
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ]),
        ));
  }
}
