import 'package:flutter/material.dart';
import 'package:live_score/src/views/live_score/widgets/searchbar.dart';

class homepageheader extends StatefulWidget {
  const homepageheader({super.key});

  @override
  State<homepageheader> createState() => _homepageheaderState();
}

class _homepageheaderState extends State<homepageheader> {
  final searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
          color: Color(0xFF4F8CEA),
          // color: Color(0xFF125ED1),
          borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(0), bottomLeft: Radius.circular(0))),
      child: Stack(
        children: [

          Positioned.fill(child:Image.asset('assets/images/herosection-bg.png',fit: BoxFit.cover,
            alignment: Alignment.bottomCenter,)),
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF4C84D8),
                      Colors.transparent,
                      Colors.black.withOpacity(0.18),
                      Colors.black.withOpacity(0.20)
                    ],
                    stops: const [
                      0.01,
                      0.01,
                      0.55,
                      0.89,
                    ],
                  ),
                ),
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 40,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: ClipOval(child: Padding(
                            padding: const EdgeInsets.only(top:8),
                            child: Image.asset('assets/images/avator.png',fit: BoxFit.cover,),
                          ))
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ready for a match?',
                              textAlign: TextAlign.center,
                              style: textTheme.headlineSmall?.copyWith(
                                fontSize: 15,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600),
                            ),
                            Text(
                              'Stay updated with live scores',
                              textAlign: TextAlign.center,
                              style: textTheme.headlineSmall?.copyWith(
                                  fontSize: 13,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                      ),
                      child: const Icon(
                        Icons.notifications_rounded,
                        color: Color(0xFFFFD324),
                        size: 23,
                      ),
                    ),
                  ),


                ],
              ),
              SizedBox(height: 15,),
              Searchbar(controller: searchController,hintText: 'Search teams',
                  onChanged: (value){
                    print(value);
                  })
            ],
          ),
        ],
      ),
    );
  }
}
