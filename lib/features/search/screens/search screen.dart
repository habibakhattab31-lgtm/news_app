import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/home/screens/cubit/home_cubit.dart';

import '../../home/widgets/custom_text_widget.dart';
import 'package:news_app/features/search/cubit/search_cubit.dart';
class search_screen extends StatefulWidget {
  const search_screen({super.key});

  @override
  State<search_screen> createState() => _search_screenState();
}

class _search_screenState extends State<search_screen> {

  @override
  Widget build(BuildContext context) {
    final size=MediaQuery.sizeOf(context);
    return  Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("search",style: TextStyle(fontSize: 30),),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 30,
          ),
         Padding(
           padding: const EdgeInsets.symmetric(vertical: 0.8,horizontal: 10),
           child: CustomTextField(
               controller: TextEditingController(),
               onFieldSubmitted: (value){
             context.read<SearchCubit>().getArticalsBySearch(query: value,
                 language: context.locale.languageCode);
               }),
         ),
          SizedBox(

            height: 20,
          ),
          BlocBuilder<SearchCubit, SearchState>(
            builder: (context, state) {
              if (state is SearchLoading){
                return const Center(child: CircularProgressIndicator(),);
              }
              else if (state is SearchFailure){
                return Center(child: Text(state.error),);
              }
              else if (state is SearchSuccess) {
                return Column(
                  children: [
                    Expanded(child: ListView.builder
                      (itemCount: state.HomeModel.articles.length,
                        itemBuilder: (context, index) {
                          return Row(
                            children: [
                              SizedBox(
                                width:100.w,
                                height:100.h,
                                child: CachedNetworkImage(imageUrl:
                                state.HomeModel.articles[index].urlToImage??'',
                                  errorWidget:(context,url,erorr) =>
                                  const Icon(Icons.error) ,),
                              ),
                              SizedBox(width: 20,
                              ),
                              ConstrainedBox(
                                constraints:BoxConstraints(
                                    maxWidth: size.width*0.5
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(state.HomeModel.articles[index].title??'',style: TextStyle(fontSize: 20.sp),),
                                    SizedBox(height: 10,),
                                    Text(state.HomeModel.articles[index].author??'',style: TextStyle(fontSize: 20,color: Colors.deepPurple),)
                                  ],
                                ),
                              ),

                            ],
                          );

                        })
                    )
                  ],
                );
              }
              return SizedBox.shrink();
            },
          ),

        ],
      ),
    );
  }
}
