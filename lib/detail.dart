import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  final int menuIndex;
  

  const DetailPage({super.key, required this.menuIndex});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late int currentLikes;
  bool isLiked = false;

  @override
  void initState(){
    super.initState();
    // currentLikes = widget.menu.totalLikes
  }
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}