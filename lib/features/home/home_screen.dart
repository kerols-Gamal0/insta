import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:insta/features/home/models/postmodel.dart';
import 'package:insta/features/home/models/storymodel.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  List<Storymodel> stories = [
    Storymodel(image: 'assets/images/google.png', text: 'Your Story'),
    Storymodel(image: 'assets/images/youtube.png', text: 'YouTube'),
    Storymodel(image: 'assets/images/facebook.png', text: 'Facebook'),
    Storymodel(image: 'assets/images/linkedin.png', text: 'Linkedin'),
    Storymodel(image: 'assets/images/github.png', text: 'GitHub'),
  ];
  List<Postmodel> posts = [
    Postmodel(
      icons: IconlyBold.heart,
      imageProfile: 'assets/images/Astro.jpg',
      post: 'assets/images/Astro.jpg',
      subtitle: 'GDGoC Benha Astro',
      title: 'Astro',
      isLike: true,
    ),
    Postmodel(
      icons: IconlyLight.heart,
      imageProfile: 'assets/images/flutter.jpg',
      post: 'assets/images/flutter.jpg',
      subtitle: 'GDGoC Benha Flutter Team',
      title: 'Flutter',
      isLike: false,
    ),
    Postmodel(
      icons: IconlyBold.heart,
      imageProfile: 'assets/images/backend.jpg',
      post: 'assets/images/backend.jpg',
      subtitle: 'GDGoC Benha BackEnd Team',
      title: 'BackEnd',
      isLike: true,
    ),
    Postmodel(
      icons: IconlyLight.heart,
      imageProfile: 'assets/images/cyber.jpg',
      post: 'assets/images/cyber.jpg',
      subtitle: 'GDGoC Benha Cyber Team',
      title: 'Cyber',
      isLike: false,
    ),
    Postmodel(
      icons: IconlyBold.heart,
      imageProfile: 'assets/images/data_science.jpg',
      post: 'assets/images/data_science.jpg',
      subtitle: 'GDGoC Benha Data Science Team',
      title: 'Data Science',
      isLike: true,
    ),
    Postmodel(
      icons: IconlyLight.heart,
      imageProfile: 'assets/images/front_end.jpg',
      post: 'assets/images/front_end.jpg',
      subtitle: 'GDGoC Benha FrontEnd Team',
      title: 'FrontEnd',
      isLike: false,
    ),
    Postmodel(
      icons: IconlyBold.heart,
      imageProfile: 'assets/images/gdgcover2.jpg',
      post: 'assets/images/gdgcover2.jpg',
      subtitle: 'GDGoC Benha GDG Cover',
      title: 'GDG',
      isLike: true,
    ),
    Postmodel(
      icons: IconlyLight.heart,
      imageProfile: 'assets/images/ocp.jpg',
      post: 'assets/images/ocp.jpg',
      subtitle: 'GDGoC Benha OCP Team',
      title: 'OCP',
      isLike: false,
    ),
    Postmodel(
      icons: IconlyBold.heart,
      imageProfile: 'assets/images/ui_ux.jpg',
      post: 'assets/images/ui_ux.jpg',
      subtitle: 'GDGoC Benha UI/UX Team',
      title: 'UI/UX',
      isLike: true,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Instagramy', style: TextStyle(fontSize: 25)),
        actions: [
          Icon(IconlyLight.profile),
          SizedBox(width: 10),
          Icon(IconlyLight.notification),
          SizedBox(width: 5),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Column(
          children: [
            Row(children: [Text('Stories', style: TextStyle(fontSize: 20))]),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 80,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      CircleAvatar(
                        radius: 30,

                        backgroundImage: Image.asset(
                          stories[index].image,
                        ).image,
                      ),
                      Text(stories[index].text),
                    ],
                  );
                },
                separatorBuilder: (context, index) => SizedBox(width: 10),
                itemCount: stories.length,
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.separated(
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  return Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundImage: Image.asset(
                              posts[index].imageProfile,
                            ).image,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: .start,
                              crossAxisAlignment: .start,
                              children: [
                                Text(
                                  posts[index].title,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: .bold,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  posts[index].subtitle,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(IconlyLight.more_circle, color: Colors.grey),
                        ],
                      ),
                      SizedBox(height: 15),
                      Container(
                        width: double.infinity,
                        height: 350,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Image.asset(
                          posts[index].post,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(
                            posts[index].icons,
                            color: posts[index].isLike
                                ? Colors.red
                                : Colors.grey,
                          ),
                          SizedBox(width: 10),
                          Text('7.5K', style: TextStyle(fontWeight: .bold)),
                          SizedBox(width: 5),
                          Icon(IconlyLight.chat, color: Colors.grey),
                          SizedBox(width: 5),
                          Text('150', style: TextStyle(fontWeight: .bold)),
                          SizedBox(width: 10),
                          Icon(IconlyLight.send),
                          Spacer(),
                          Icon(Icons.save_alt_rounded, color: Colors.grey),
                        ],
                      ),
                      SizedBox(height: 10),
                      Divider(color: Colors.grey),
                    ],
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: 10),
                itemCount: posts.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
