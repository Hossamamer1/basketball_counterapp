/*import 'package:flutter/material.dart';

void main() {
  runApp(basketballCounterApp());
}

class basketballCounterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(backgroundColor: Colors.orangeAccent,
        title: Text("points counter"),),
        
        body: Column(
          children: [
            Row(
              children: [
                Column(
                  children: [
                    Text ("Team A",style: TextStyle(fontSize: 40),
                    ),
                  Text("0",style: TextStyle(fontSize: 200),),
                  
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(child: Text("Add 1 Point",style: TextStyle(fontSize: 20),),color: Colors.orangeAccent,),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(child: Text("Add 2 Point",style: TextStyle(fontSize: 20),),color: Colors.orangeAccent,),
                ),
                Padding(
                  padding: const EdgeInsets.all(.0),
                  child: Container(child: Text("Add 3 Point",style: TextStyle(fontSize: 20),),color: Colors.orangeAccent,),
                ),      
                  ],
                
                ),Spacer(flex: 1,),
              
               Column(
                  children: [
                    Text ("Team B",style: TextStyle(fontSize: 40),
                    ),
                  Text("0",style: TextStyle(fontSize: 200),),
                  
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(child: Text("Add 1 Point",style: TextStyle(fontSize: 20),),color: Colors.orangeAccent,),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(child: Text("Add 2 Point",style: TextStyle(fontSize: 20),),color: Colors.orangeAccent,),
                ),
                Padding(
                  padding: const EdgeInsets.all(.0),
                  child: Container(child: Text("Add 3 Point",style: TextStyle(fontSize: 20),),color: Colors.orangeAccent,),
                ),      
                  ],
                
                ),
            ],
            ),
               Container(child: Text("Reset",style: TextStyle(fontSize: 30),),color: Colors.orangeAccent,),          
],
        ),
        
      ),
    );
  }
}*/
import 'package:flutter/material.dart';

void main() {
  runApp(basketballCounterApp());
}

class basketballCounterApp extends StatefulWidget {
  @override
  State<basketballCounterApp> createState() => _basketballCounterAppState();
}

class _basketballCounterAppState extends State<basketballCounterApp> {
  int teamApoints = 0;

  int teamBpoints = 0;

  void addOnePoint() {
    print("add one point");
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.orangeAccent,
          title: Text("points counter", style: TextStyle(color: Colors.white)),
        ),

        body: Column(
          children: [
            Spacer(flex: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text("Team A", style: TextStyle(fontSize: 32)),
                    Text("$teamApoints", style: TextStyle(fontSize: 150)),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                      ),
                      onPressed: () {
                        
                        setState(() {teamApoints++;});

                        
                      },
                      child: Text(
                        "Add 1 point",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                      ),
                      onPressed: () {
                        
                        setState(() {teamApoints = teamApoints + 2;});
                        
                      },
                      child: Text(
                        "Add 2 point",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                      ),
                      onPressed: () {
                        
                        setState(() {teamApoints = teamApoints + 3;});
                        
                      },
                      child: Text(
                        "Add 3 point",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                ),
                Container(
                  child: VerticalDivider(color: Colors.grey, thickness: 1),
                  height: 400,
                ),
                Column(
                  children: [
                    Text('Team B', style: TextStyle(fontSize: 32)),
                    Text("$teamBpoints", style: TextStyle(fontSize: 150)),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                      ),
                      onPressed: () {
                        
                        setState(() {teamBpoints++;});
                        
                      },
                      child: Text(
                        "Add 1 point",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                      ),
                      onPressed: () {
                        
                        setState(() {teamBpoints += 2;});
                        
                      },
                      child: Text(
                        "Add 2 point",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                      ),
                      onPressed: () {
                        
                        setState(() {teamBpoints += 3;});
                      },
                      child: Text(
                        "Add 3 point",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Spacer(flex: 1),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orangeAccent,
              ),
              onPressed: () {
                setState(() {
                  teamApoints = 0;
                  teamBpoints = 0;
                });
              },
              child: Text("Reset", style: TextStyle(color: Colors.black)),
            ),
            Spacer(flex: 1),
          ],
        ),
      ),
    );
  }
}
