
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/app_colors.dart';
import 'package:news_app/features/home/screens/home_model.dart';
import 'package:news_app/features/home/screens/news_details_screen.dart';
import 'cubit/home_cubit.dart';




class home_screen extends StatefulWidget {
  const home_screen({super.key});

  @override
  State<home_screen> createState() => _home_screenState();
}

class _home_screenState extends State<home_screen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().getArticales(query: "apple");
  }
  @override

  Widget build(BuildContext context) {
    final String title;

    final size=MediaQuery.sizeOf(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SafeArea(
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeLoading){
                return const Center(child: CircularProgressIndicator(),);
              }
              else if (state is HomeFailure){
                return Center(child: Text(state.error),);
              }
              else if (state is HomeSuccess) {
                return Column(
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    SizedBox(
                      height: 50,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          ArticalCard(title: 'explore'),
                          ArticalCard(title: 'sport'),
                          ArticalCard(title: 'travel'),
                          ArticalCard(title: 'technology'),
                          ArticalCard(title: 'business'),
                          ArticalCard(title: 'entertainment')
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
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
                                    InkWell(
                                      onTap: (){
                                        Navigator.push(context, MaterialPageRoute(builder: (context)=>news_details(Article: state.HomeModel.articles[index])));
                                      },
                                      child: Text(state.HomeModel.articles[index].title??''
                                        ,style: TextStyle(fontSize: 20.sp),
                                      ),
                                    ),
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
        ),
      ),
    );
  }
}
class ArticalCard extends StatelessWidget {
  const ArticalCard({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
  builder: (context, state) {
    return InkWell(
      onTap: (
          ){
        context.read<HomeCubit>().getArticales(query: title);
      },
      child: Container(
        margin: EdgeInsetsDirectional.only(start: 20),
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: app_color.backgroundColor,
           border: state is HomeSuccess && title == title
               ?Border.all(color: Colors.white)
          :Border.all(color:Colors.black),
           borderRadius: BorderRadius.circular(10),
        ),
        child: Text(title.tr(),style: TextStyle(fontSize: 30),),
      ),
    );
  },
);
  }
}
