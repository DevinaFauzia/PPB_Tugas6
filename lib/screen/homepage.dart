import 'package:flutter/material.dart';
import '../widget/grid.dart';
import '../widget/list.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, 
      child: Scaffold(
        appBar: AppBar(
          title: Text('List View dan Grid View'),
          centerTitle: true,
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon (Icons.list), text: 'ListView',),
              Tab(icon: Icon (Icons.grid_on), text: 'GridView',),
            ]
          ),
        ),

        body: TabBarView(
          children: [
          TampilanList(),
          TampilanGrid()
          ]
          ),

      )
    );
  }
}
