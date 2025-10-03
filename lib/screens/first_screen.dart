import 'package:flutter/material.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> with TickerProviderStateMixin{
  late Animation<Color?>_animation;
  late AnimationController _controller;
  @override
  void dispose()
  {
    super.dispose();
    _controller.dispose();
  }
  @override
  void initState()
  {
    _controller=AnimationController(
        vsync: this,
      duration: Duration(seconds: 3),
      reverseDuration: Duration(seconds: 3)
    );
    super.initState();
    _animation=ColorTween(begin: Colors.blue,end: Colors.red).animate(_controller);

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Animated Builder Basics"),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 20,),
            _getcontainer(),
            Spacer(),
            _getbuttons(),

          ],
        ),
      ),

    );
  }
  Widget _getcontainer()
  {
    return AnimatedBuilder(
        animation: _controller,
        child:_getchild() ,
        builder: (context,child){
          return Container(
            height: 250,
            width: 250,
            color: _animation.value,
            child: child,

          );
        },

    );

  }
  Widget _getchild()
  {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _gettext("Animated"),
        _gettext("Builder"),
        _gettext("Widget")

      ],
    );
  }
  Widget _gettext(String t)
  {
    return Text(t,
      style: TextStyle(
        fontSize: 13,
        color: Colors.black
      ),
    );
  }

Widget _getbuttons()
{
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      ElevatedButton(onPressed: (){
        _controller.forward();
      }, child: Text("Forward")),
      ElevatedButton(onPressed: (){
        _controller.reverse();
      }, child: Text("Reverse")),
      ElevatedButton(onPressed: (){
        _controller.stop();
      }, child: Text("Stop"))


    ],
  );
}
}
