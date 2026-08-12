import 'package:flutter/material.dart';

import 'customer_home_screen.dart';
import 'customer_register_screen.dart';

class CustomerLoginScreen extends StatefulWidget {
  const CustomerLoginScreen({super.key});

  @override
  State<CustomerLoginScreen> createState() =>
      _CustomerLoginScreenState();
}

class _CustomerLoginScreenState
    extends State<CustomerLoginScreen>
    with SingleTickerProviderStateMixin {

  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();

  final TextEditingController mobileController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  bool obscurePassword = true;
  bool rememberMe = false;

  late AnimationController _animationController;
  late Animation<double> _floatingAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _floatingAnimation = Tween<double>(
      begin: -10,
      end: 10,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  InputDecoration textDecoration(
      String hint,
      IconData icon,
      {Widget? suffix}) {

    return InputDecoration(

      hintText: hint,

      prefixIcon: Icon(
        icon,
        color: Colors.green,
      ),

      suffixIcon: suffix,

      filled: true,

      fillColor: Colors.grey.shade100,

      border: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(30),
        borderSide: const BorderSide(
          color: Colors.green,
          width: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        width: double.infinity,

        decoration: const BoxDecoration(

          gradient: LinearGradient(

            begin: Alignment.topCenter,

            end: Alignment.bottomCenter,

            colors: [

              Color(0xff2E7D32),

              Color(0xff81C784),

            ],

          ),

        ),

        child: SafeArea(

          child: SingleChildScrollView(

            padding: const EdgeInsets.all(20),

            child: Column(

              children: [

                const SizedBox(height: 20),

                AnimatedBuilder(

                  animation: _animationController,

                  builder: (context, child) {

                    return Transform.translate(

                      offset: Offset(
                        0,
                        _floatingAnimation.value,
                      ),

                      child: child,

                    );

                  },

                  child: Image.asset(

                    "assets/images/customer.png",

                    height: 230,

                  ),

                ),

                const SizedBox(height: 20),

                const Text(

                  "Nattu Rusi",

                  style: TextStyle(

                    fontSize: 34,

                    color: Colors.white,

                    fontWeight: FontWeight.bold,

                  ),

                ),

                const SizedBox(height: 8),

                const Text(

                  "Fresh Country Chicken & Eggs",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 17,

                  ),

                ),

                const SizedBox(height: 30),

                Container(

                  padding: const EdgeInsets.all(25),

                  decoration: BoxDecoration(

                    color: Colors.white,

                    borderRadius:
                        BorderRadius.circular(30),

                    boxShadow: const [

                      BoxShadow(

                        color: Colors.black12,

                        blurRadius: 12,

                      ),

                    ],

                  ),

                  child: Form(

                    key: _formKey,

                    child: Column(

                      children: [

                        const Text(

                          "Customer Login",

                          style: TextStyle(

                            fontSize: 28,

                            fontWeight:
                                FontWeight.bold,

                            color: Colors.green,

                          ),

                        ),

                        const SizedBox(height: 30),

//=================== PHASE 2 START ===================
TextFormField(
  controller: mobileController,
  keyboardType: TextInputType.phone,
  decoration: textDecoration(
    "Mobile Number",
    Icons.phone,
  ),
  validator: (value) {
    if (value == null || value.isEmpty) {
      return "Please enter mobile number";
    }

    if (value.length != 10) {
      return "Enter valid 10 digit mobile number";
    }

    return null;
  },
),

const SizedBox(height: 20),

TextFormField(
  controller: passwordController,
  obscureText: obscurePassword,
  decoration: textDecoration(
    "Password",
    Icons.lock,
    suffix: IconButton(
      icon: Icon(
        obscurePassword
            ? Icons.visibility
            : Icons.visibility_off,
      ),
      onPressed: () {
        setState(() {
          obscurePassword = !obscurePassword;
        });
      },
    ),
  ),
  validator: (value) {
    if (value == null || value.isEmpty) {
      return "Please enter password";
    }

    if (value.length < 6) {
      return "Password should be minimum 6 characters";
    }

    return null;
  },
),

const SizedBox(height: 10),

Row(
  children: [

    Checkbox(
      value: rememberMe,
      activeColor: Colors.green,
      onChanged: (value) {
        setState(() {
          rememberMe = value ?? false;
        });
      },
    ),

    const Text(
      "Remember Me",
      style: TextStyle(
        fontWeight: FontWeight.w500,
      ),
    ),

    const Spacer(),

    TextButton(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Forgot Password - Coming Soon",
            ),
          ),
        );
      },
      child: const Text(
        "Forgot Password?",
        style: TextStyle(
          color: Colors.green,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),

  ],
),

const SizedBox(height: 25),

//=================== PHASE 3 START ===================
SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.green,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      elevation: 5,
    ),
    onPressed: () {
      if (_formKey.currentState!.validate()) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Login Successful"),
            backgroundColor: Colors.green,
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const CustomerHomeScreen(),
          ),
        );

      }
    },
    icon: const Icon(
      Icons.login,
      color: Colors.white,
    ),
    label: const Text(
      "LOGIN",
      style: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),

const SizedBox(height: 20),

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [

    const Text(
      "Don't have an account?",
      style: TextStyle(
        fontSize: 16,
      ),
    ),

    TextButton(
      onPressed: () {

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const CustomerRegisterScreen(),
          ),
        );

      },
      child: const Text(
        "Register",
        style: TextStyle(
          color: Colors.green,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    ),

  ],
),

const SizedBox(height: 15),

const Divider(),

const SizedBox(height: 10),

const Text(
  "Fresh Country Chicken Directly From Farm",
  textAlign: TextAlign.center,
  style: TextStyle(
    color: Colors.grey,
    fontSize: 14,
  ),
),

const SizedBox(height: 5),

const Text(
  "© 2026 Nattu Rusi",
  style: TextStyle(
    color: Colors.grey,
    fontSize: 12,
  ),
),

                      ],
                    ),
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}