import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: MemziCard(),
  ));
}

class MemziCard extends StatefulWidget {
  const MemziCard({super.key});

  @override
  State<MemziCard> createState() => _MemziCardState();
}

class _MemziCardState extends State<MemziCard> {

  int level = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: Text(
            "Gen ID Card",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        backgroundColor: Colors.grey[850],
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            setState(() {
              level+=1;
            });
          },
          child: Icon(
              Icons.add,
              color: Colors.white,
          ),
          backgroundColor: Colors.grey[600],
      ),
      body: Padding(
          padding: EdgeInsetsGeometry.fromLTRB(30, 40, 30, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget> [
              Center(
                child: CircleAvatar(
                  backgroundImage: AssetImage('assets/cartoon_4.jpg'),
                  radius: 30.0,
                ),
              ),
              Divider(
                height: 60.0,
                color: Colors.yellow[900],
              ),
              Text(
                'NAME',
                style: TextStyle(
                  color: Colors.white,
                  letterSpacing: 2.0,
                  fontSize: 18,
                ),
              ),
              SizedBox(
                height: 3.0,
              ),
              Text(
                'Gen_M',
                style: TextStyle(
                  color: Colors.yellow,
                  letterSpacing: 2.0,
                  fontSize: 16,
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              Text(
                'LEVEL',
                style: TextStyle(
                  color: Colors.white,
                  letterSpacing: 2.0,
                  fontSize: 18,
                ),
              ),
              SizedBox(
                height: 3.0,
              ),
              Text(
                '$level',
                style: TextStyle(
                  color: Colors.yellow,
                  letterSpacing: 2.0,
                  fontSize: 16,
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              Row(
                // mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget> [
                  Icon(
                      Icons.email,
                      color: Colors.grey[400],
                  ),
                  SizedBox(
                    width: 5.0,
                  ),
                  Text(
                    'genm.gmail.com',
                    style: TextStyle(
                      color: Colors.grey[400],
                      letterSpacing: 1.0,
                    ),
                  ),
                ],
              ),
              Image.asset('assets/cartoon_4.jpg'),
            ],
          ),
      ),
    );
  }
}
