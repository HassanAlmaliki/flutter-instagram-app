import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:insagram_app/constants/SizeOfConfig.dart';

import '../constants/circular_image.dart';
import '../constants/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Container(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 0),
          width: MediaQuery.of(context).size.width,
          height: getProportionalHeight(60),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgPicture.asset(
                'assets/svg/instagram.svg',
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image(
                    image: AssetImage('assets/images/more.png'),
                    width: getProportionalWidth(25),
                    height: getProportionalHeight(25),
                    fit: BoxFit.cover,
                  ),
                  SizedBox(
                    width: getProportionalWidth(15),
                  ),
                  Image(
                    image: AssetImage('assets/images/messenger.png'),
                    width: getProportionalWidth(25),
                    height: getProportionalHeight(25),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        physics: const BouncingScrollPhysics(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stories Section
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: getProportionalHeight(110),
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.only(
                  left: 20,
                  right: 0,
                  top: 5,
                  bottom: 10,
                ),
                scrollDirection: Axis.horizontal,
                itemCount: stories.length,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: Stack(
                        clipBehavior: Clip.hardEdge,
                        alignment: Alignment.center,
                        children: [
                          Column(
                            children: [
                              CircularImage(
                                width: getProportionalWidth(70),
                                height: getProportionalHeight(70),
                                imageUrl: 'assets/images/profile.jpg',
                                outlineColor: Colors.red,
                                outlineWidth: 2.5,
                              ),
                              const SizedBox(height: 3),
                              const Text('Your Story')
                            ],
                          ),
                          Positioned(
                            bottom: 24,
                            right: -1,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              padding: const EdgeInsets.all(4),
                              child: const Center(
                                child: Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                              width: getProportionalWidth(30),
                              height: getProportionalWidth(30),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularImage(
                          width: getProportionalWidth(70),
                          height: getProportionalHeight(70),
                          imageUrl: stories[index].profilePic,
                          outlineWidth: 2.5,
                          outlineColor: Colors.red,
                        ),
                        SizedBox(height: getProportionalHeight(3)),
                        Text(
                          stories[index].userName,
                          style: const TextStyle(fontSize: 12),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: getProportionalHeight(20)),

            // Posts Section - Fixed the overflow issue here
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: posts.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // User info row
                      Padding(
                        padding: const EdgeInsets.only(left: 10, right: 20, top: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                CircularImage(
                                  imageUrl: posts[index].profilePic,
                                  width: getProportionalWidth(35),
                                  height: getProportionalHeight(35),
                                ),
                                SizedBox(width: getProportionalWidth(8)),
                                Text(
                                  posts[index].userName,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: getProportionalWidth(13),
                                  ),
                                ),
                                if (posts[index].isVerified)
                                  const Icon(
                                    Icons.verified,
                                    color: Colors.blue,
                                    size: 15,
                                  ),
                              ],
                            ),
                            const Icon(Icons.more_vert_outlined, size: 20),
                          ],
                        ),
                      ),

                      SizedBox(height: getProportionalHeight(10)),

                      // Post image
                      Image.asset(
                        posts[index].postUrl,
                        width: MediaQuery.of(context).size.width,
                        height: getProportionalHeight(300),
                        fit: BoxFit.cover,
                      ),

                      SizedBox(height: getProportionalHeight(10)),

                      // Interaction buttons
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.favorite_border_outlined, size: 28),
                                SizedBox(width: getProportionalWidth(15)),
                                SvgPicture.asset(
                                  'assets/svg/comment.svg',
                                  width: getProportionalWidth(25),
                                  height: getProportionalHeight(25),
                                ),
                                SizedBox(width: getProportionalWidth(15)),
                                SvgPicture.asset(
                                  'assets/svg/sent.svg',
                                  width: getProportionalWidth(25),
                                  height: getProportionalHeight(25),
                                ),
                              ],
                            ),
                            const Icon(Icons.bookmark_border_outlined, size: 28),
                          ],
                        ),
                      ),

                      SizedBox(height: getProportionalHeight(8)),

                      // Likes count
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Text(
                          '${posts[index].likes.toString()} likes, liked by 0_x1k and ${posts[index].likes - 1} others',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: getProportionalWidth(14),
                          ),
                        ),
                      ),

                      SizedBox(height: getProportionalHeight(5)),

                      // Post description
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: RichText(
                          text: TextSpan(
                            style: DefaultTextStyle.of(context).style,
                            children: [
                              TextSpan(
                                text: posts[index].userName,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: getProportionalWidth(14),
                                ),
                              ),
                              TextSpan(
                                text: ' ${posts[index].postDesc}',
                                style: TextStyle(
                                  fontWeight: FontWeight.normal,
                                  fontSize: getProportionalWidth(14),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: getProportionalHeight(5)),

                      // Comments section
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Text(
                          'View all ${posts[index].comments} Comments',
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: getProportionalWidth(13),
                          ),
                        ),
                      ),

                      SizedBox(height: getProportionalHeight(5)),

                      // Upload time
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Text(
                          '${posts[index].uploadedOn} ago',
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: getProportionalWidth(12),
                          ),
                        ),
                      ),

                      SizedBox(height: getProportionalHeight(15)),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}