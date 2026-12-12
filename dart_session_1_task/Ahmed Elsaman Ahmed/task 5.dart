//import 'dart:async';
//import 'package:flutter1/stylish.dart';
//import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});
  @override
  State<CounterPage> createState() => _CounterPageState();
}
class _CounterPageState extends State<CounterPage> {
  @override
Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return
    SafeArea(child:DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container( height: size.height*.45, width: size.width, decoration:  BoxDecoration(color: Colors.blueGrey)),
                Positioned( top: size.height * 0.3 - 80,left: 0,right: 0,
                  child: Center(
                    child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.black,
                            width: 4,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 80,
                          // backgroundImage: AssetImage("asset/images/image.jpg"),
                          backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQN1OJAJoA3GdJzdBPY4Tvnd1T_GPRFi2Tt5lN0uOPYLQ&s=10"),
                        ),
                      ),
                  ),),
                Positioned(bottom: 0,left: 0, right: 0,
                  child: TabBar(
                    tabs: [
                      Tab(child: Text( "About" ,style: const TextStyle( fontSize:20 , color: Colors.black)),),
                      Tab(child: Text( "Post" ,style: const TextStyle( fontSize:20  ,  color: Colors.black)),),
                    ],
                  ),
                )
              ],
            ),
            Expanded(child: TabBarView(children: [
              Column(
                children: <Widget>[
                  Text("User : Ahmed Elsaman Ahmed ", style: const TextStyle( fontSize: 20,color: Colors.black)),
                  Text("track : Ai Automation & Agent  ", style: const TextStyle( fontSize: 20,color: Colors.black)),
                  Text("Collage : FCIS ", style: const TextStyle( fontSize: 20,color: Colors.black)),
                  Text("Age : 19", style: const TextStyle( fontSize:20,color: Colors.black)),
                  Text("city : Qena ", style: const TextStyle( fontSize:20,color: Colors.black)),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  Image.network(
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAWfOT8f45dwGPAjXr6_qu1RlO9Hc3OgtTfEFNvXsTsw&s=10",
                    width: 200,
                    height: 200,
                    fit: BoxFit.contain,
                  ),
                  Image.network(
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTU8rBsRkeQKd1gV6kSpQCiy9ftQH9__WlTahiAfsP2Cw&s=10",
                    width: 200,
                    height: 200,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ])),
          ],
        ),
      ),
    ) );
    }
}
