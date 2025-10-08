import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home/screens/home_model.dart';

import 'cubit/home_cubit.dart';

class news_details extends StatefulWidget {
  final articleModel Article;

  const news_details({super.key, required this.Article});

  @override
  State<news_details> createState() => _news_detailsState();
}

class _news_detailsState extends State<news_details> {
  @override
  Widget build(BuildContext context) {
    final size=MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(

      ),
      body:
      ListView(
        children: [
            Text(widget.Article.title??'',style: TextStyle(
              fontSize: 30
            ),),
            SizedBox(
              height: 20,
            ),
            SizedBox(
              width: size.width,
                height: 250,
                child: CachedNetworkImage(imageUrl:widget.Article.urlToImage??'')),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(widget.Article.author??''),
                    SizedBox(
                      width: 30,
                    ),
                    Text(widget.Article.publishedAt??'')
                  ],
                ),
          SizedBox(
            height: 20,
          ),
          Text(widget.Article.description??'',style: TextStyle(
            fontSize: 30
          ),)

             ]
      )


    );
  }
}
