import 'package:flutter/material.dart';

import 'package:news_app/widgets/CategoryListView.dart';
import 'package:news_app/widgets/ItemWidget.dart';
import 'package:news_app/widgets/constants.dart';
import 'package:readmore/readmore.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffeab676),
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 80,
        title: Text("NewsApp", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Color(0xff019689),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: CategoryListView()),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              child: Text(
                "GeneralNews ",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return const ItemWidget();
            }, childCount: 10),
          ),
        ],
      ),
    );
  }
}
