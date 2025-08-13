import 'package:flutter/material.dart';

import '../../../constants.dart';
import '../../widgets/text_input_field.dart';

class SignupScreen extends StatelessWidget {
   SignupScreen({Key? key}) : super(key: key);
  final TextEditingController _emailController =TextEditingController();
  final TextEditingController _passwordController =TextEditingController();
   final TextEditingController _usernameController =TextEditingController();


   @override
  Widget build(BuildContext context) {
    return  Scaffold(
        body: Container(
          alignment: Alignment.center,
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children:[
                Text(
                  'Tiktok',
                  style: TextStyle(
                    fontSize: 35,
                    color:buttonColor,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const  Text('Register',
                  style: TextStyle(
                    fontSize: 25,

                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                Stack(
                  children: [
                    const CircleAvatar(
                      radius: 64,
                      backgroundImage:NetworkImage('https://media.istockphoto.com/id/1332100919/vector/man-icon-black-icon-person-symbol.jpg?s=1024x1024&w=is&k=20&c=3tq1Z6hSIBaqB7XIFbvi2PAWnDz4zjHI64RhGJOQON4=') ,
                    //  backgroundColor: Colors.blue,
                    ),
                    Positioned(
                      bottom: -10,
                      left:80,
                      child: IconButton(
                        onPressed:()=>authController.pickImage(),
                        icon: const Icon(
                          Icons.add_a_photo,
                        ) ,),
                    ),
                  ],
                ),
                SizedBox(
                  height: 25.0,
                ),
                Container(
                    width:MediaQuery.of(context).size.width,
                    margin:const EdgeInsets.symmetric(horizontal:20),
                    child: TextInputField(
                      controller:  _usernameController,
                      labelText: 'Username',
                      icon:Icons.person,
                    )
                ),
                SizedBox(
                  height: 25.0,
                ),

                Container(
                    width:MediaQuery.of(context).size.width,
                    margin:const EdgeInsets.symmetric(horizontal:20),
                    child: TextInputField(
                      controller:  _emailController,
                      labelText: 'Email',
                      icon:Icons.email,
                    )
                ),
                SizedBox(
                  height: 20.0,
                ),
                Container(
                    width:MediaQuery.of(context).size.width,
                    margin:const EdgeInsets.symmetric(horizontal:20),
                    child: TextInputField(
                      controller:  _passwordController,
                      labelText: 'Password',
                      icon:Icons.lock,
                      isObscure: true,
                    )
                ),
                SizedBox(
                  height: 30.0,
                ),
                Container(
                    width: MediaQuery.of(context).size.width-40 ,
                    height:50,
                    decoration:BoxDecoration(
                      color: buttonColor,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(5),
                      ),
                    ),
                    child:InkWell(
                      onTap:() =>authController.registerUser(
                          _usernameController.text,
                          _emailController.text,
                          _passwordController.text,
                          authController.profilePhoto,
                      ),
                      child: Center(
                        child:  Text(
                          'Register',style:TextStyle(
                          fontSize:20,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,

                        ),

                        ),
                      ),
                    )

                ),
                const  SizedBox(
                  height: 15,
                ),
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:[
                      const Text('Already have an account?',
                        style: TextStyle(
                          fontSize: 20.0,
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      InkWell(
                        onTap:(){
                          print('Navigating User');
                        } ,
                        child: Text(
                          'Login',
                          style:TextStyle(
                            fontSize:20,
                            color: buttonColor,
                          ),
                        ),
                      ),
                    ]
                )

              ]
          ),
        )
    );
  }
  void loginUser(String email,String password)async{
     try{

     }
     catch(e){

     }
  }
}
