import 'package:flutter/material.dart';

// MAIN FUNCTION - eto ang entry point ng app
// Kapag sinimulan ang app, ito ang unang tumatakbo
void main() {
  runApp(const MyApp()); // sinisimulan nito ang MyApp widget
}

// MyApp CLASS - root widget ng buong application
// StatelessWidget ibig sabihin hindi nagbabago ang state nito
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp - nagbibigay ng basic material design structure
    // Ito ang nagse-setup ng theme, title, at home page ng app
    return MaterialApp(
      title: 'Instagram UI', // title ng app (makikita sa recent apps)
      theme: ThemeData(
        primarySwatch: Colors.blue, // primary color theme (di masyado nagagamit)
        scaffoldBackgroundColor: Colors.white, // background color ng pages
      ),
      home: const InstagramHomePage(), // eto ang unang page na ipapakita
      debugShowCheckedModeBanner: false, // tinatanggal yung "debug" banner sa upper right
    );
  }
}

// InstagramHomePage CLASS - main page ng app
// StatefulWidget dahil may mga nagbabagong data (posts, stories)
class InstagramHomePage extends StatefulWidget {
  const InstagramHomePage({super.key});

  @override
  State<InstagramHomePage> createState() => _InstagramHomePageState();
}

// _InstagramHomePageState - dito nakatira ang state at logic ng page
class _InstagramHomePageState extends State<InstagramHomePage> {
  // SAMPLE DATA PARA SA STORIES - galing sa image na sinend mo
  // List of Maps - bawat map ay isang story
  // 'image' - URL ng profile picture
  // 'isUser' - true kung "Your Story", false kung ibang users
  final List<Map<String, String>> stories = [
    {
      'name': 'Your Story', // Una sa list - sarili mong story
      'image': 'https://fastly.picsum.photos/id/22/4434/3729.jpg?hmac=fjZdkSMZJNFgsoDh8Qo5zdA_nSGUAWvKLyyqmEt2xs0', // image para sayo
      'isUser': 'true' // true para may plus button
    },
    {
      'name': 'febsxcl', // Pangalawang user (galing sa photo mo)
      'image': 'https://fastly.picsum.photos/id/58/1280/853.jpg?hmac=YO3QnOm9TpyM5DqsJjoM4CHg8oIq4cMWLpd9ALoP908', // lalaking profile
      'isUser': 'false'
    },
    {
      'name': 'jxynnz_', // Pangatlong user (nakita sa photo mo)
      'image': 'https://fastly.picsum.photos/id/84/1280/848.jpg?hmac=YFRYDI4UsfbeTzI8ZakNOR98wVU7a-9a2tGF542539s', // babaeng profile
      'isUser': 'false'
    },
    {
      'name': 'https_ino', // Pang-apat na user (galing sa photo mo)
      'image': 'https://picsum.photos/id/91/367/267', // lalaking profile
      'isUser': 'false'
    },
    {
      'name': 'alex_dev', // Panlimang user (galing sa photo mo)
      'image': 'https://picsum.photos/id/177/367/267', // lalaking profile
      'isUser': 'false'
    },
    {
      'name': 'neozep.ig', // Pang-anim na user (galing sa photo mo - correct spelling)
      'image': 'https://picsum.photos/id/203/367/267', // babaeng profile
      'isUser': 'false'
    },
  ];

  // SAMPLE DATA PARA SA POSTS
  // dynamic dahil iba-iba ang data types (String, int)
  // Ang unang post ay para kay febsxcl (galing sa photo mo)
  final List<Map<String, dynamic>> posts = [
    {
      'username': 'febsxcl', // Username na nakita sa photo mo
      'profileImage': 'https://fastly.picsum.photos/id/58/1280/853.jpg?hmac=YO3QnOm9TpyM5DqsJjoM4CHg8oIq4cMWLpd9ALoP908', // same image as stories
      'postImage': 'https://picsum.photos/400/400?random=1', // random image
      'likes': '1,234', // number of likes (as string para may comma)
      'caption': 'Enjoying the beach! 🌊 #summer #beachday', // caption ng post
      'timeAgo': '2 hours ago', // kung kelan na-post
    },
    {
      'username': 'jxynnz_', // Correct spelling ng jxyznz_ sa photo
      'profileImage': 'https://fastly.picsum.photos/id/84/1280/848.jpg?hmac=YFRYDI4UsfbeTzI8ZakNOR98wVU7a-9a2tGF542539s', // same as stories
      'postImage': 'https://picsum.photos/400/400?random=2', // ibang random image
      'likes': '892',
      'caption': 'Coffee time ☕️ #cafehopping #coffeelover',
      'timeAgo': '5 hours ago',
    },
    {
      'username': 'htpps_ino', // Correct spelling ng https_ino sa photo
      'profileImage': 'https://picsum.photos/id/91/367/267', // same as stories
      'postImage': 'https://picsum.photos/id/237/400/400', // specific image (dog)
      'likes': '2.1k', // may "k" meaning thousand
      'caption': 'New coding setup! 💻 #flutterdev #coding',
      'timeAgo': '1 day ago',
    },
  ];

  // BUILD METHOD - dito binubuo ang UI
  // Ito ang nagre-render ng lahat ng widgets sa screen
  @override
  Widget build(BuildContext context) {
    // DefaultTabController - nagma-manage ng tabs (home, search, reels, profile)
    return DefaultTabController(
      length: 4, // apat na tabs
      child: Scaffold(
        // SCAFFOLD - main structure ng page (appBar, body, bottomNavigationBar)
        // Ito ang parang skeleton ng page

        // APPBAR - yung nasa itaas na part
        appBar: AppBar(
          // ===== SIMULA NG PAGBABAGO =====
          title: ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) => const LinearGradient(
              colors: [
                Color(0xFFF9CE34), // Yellow
                Color(0xFFEE2A7B), // Pink
                Color(0xFF6228D7), // Purple
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(bounds),
            child: const Text(
              'Instagram',
              style: TextStyle(
                fontFamily: 'Billabong',
                fontSize: 32, // Nilakihan para mas kita ang gradient
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          // ===== TAPOS NG PAGBABAGO =====
          backgroundColor: Colors.white, // puting background
          elevation: 0.5, // shadow sa ilalim (0.5 lang para manipis)

          // ACTIONS - mga icons sa kanang bahagi ng appBar
          actions: [
            // Heart icon - para sa notifications/activity
            IconButton(
              icon: const Icon(Icons.favorite_border, color: Colors.black, size: 26),
              onPressed: () {
                // FUNCTION: mag-open ng activity/notifications page
                // TODO: implement activity page
                print('Notifications clicked');
              },
            ),

            // Messenger/chat icon - para sa direct messages
            IconButton(
              icon: const Icon(Icons.chat_bubble_outline, color: Colors.black, size: 26),
              onPressed: () {
                // FUNCTION: mag-open ng messages inbox
                // TODO: implement messages page
                print('Messages clicked');
              },
            ),

            // POPUP MENU BUTTON - hamburger menu (three dots/menu icon)
            PopupMenuButton<String>(
              icon: const Icon(Icons.menu, color: Colors.black, size: 26),
              onSelected: (value) {
                // FUNCTION: eto ang magha-handle kung ano ang pinili sa menu
                switch (value) {
                  case 'profile':
                    print('Navigating to profile page');
                    // dito ilalagay ang Navigator.push papuntang ProfilePage
                    break;
                  case 'saved':
                    print('Navigating to saved posts');
                    // dito ilalagay ang Navigator.push papuntang SavedPostsPage
                    break;
                  case 'settings':
                    print('Navigating to settings');
                    // dito ilalagay ang Navigator.push papuntang SettingsPage
                    break;
                  case 'logout':
                    print('Logging out');
                    // dito ilalagay ang logout functionality
                    break;
                }
              },
              itemBuilder: (BuildContext context) {
                // FUNCTION: binubuo ang list ng items sa popup menu
                return [
                  // Profile menu item
                  const PopupMenuItem(
                    value: 'profile',
                    child: Row(
                      children: [
                        Icon(Icons.person_outline, size: 22, color: Colors.black87),
                        SizedBox(width: 12), // spacing sa pagitan ng icon at text
                        Text('Profile', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ),
                  // Saved posts menu item
                  const PopupMenuItem(
                    value: 'saved',
                    child: Row(
                      children: [
                        Icon(Icons.bookmark_border, size: 22, color: Colors.black87),
                        SizedBox(width: 12),
                        Text('Saved', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ),
                  // Settings menu item
                  const PopupMenuItem(
                    value: 'settings',
                    child: Row(
                      children: [
                        Icon(Icons.settings_outlined, size: 22, color: Colors.black87),
                        SizedBox(width: 12),
                        Text('Settings', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ),
                  // Logout menu item (may red color para warning)
                  const PopupMenuItem(
                    value: 'logout',
                    child: Row(
                      children: [
                        Icon(Icons.logout, size: 22, color: Colors.red),
                        SizedBox(width: 12),
                        Text('Logout', style: TextStyle(fontSize: 16, color: Colors.red)),
                      ],
                    ),
                  ),
                ];
              },
            ),
          ],
        ),

        // BODY - eto ang main content ng page (scrollable)
        body: ListView.builder(
          // ListView.builder - efficient pag maraming items, kasi binubuild lang ang nakikita
          itemCount: posts.length + 1, // +1 para sa stories section (nas unahan)

          // itemBuilder - FUNCTION na nagbu-build ng bawat item sa list
          itemBuilder: (context, index) {
            // STORIES SECTION (index 0) - unang item sa list
            if (index == 0) {
              return Container(
                height: 110, // height ng stories section
                padding: const EdgeInsets.symmetric(vertical: 10), // top/bottom padding
                // Horizontal ListView para sa stories (naka-scroll pakanan)
                child: ListView.builder(
                  scrollDirection: Axis.horizontal, // pahalang ang scroll
                  itemCount: stories.length, // dami ng stories
                  itemBuilder: (context, storyIndex) {
                    final story = stories[storyIndex]; // kunin ang story sa index
                    final isUser = story['isUser'] == 'true'; // check kung "Your Story"

                    // Bawat story item
                    return Container(
                      width: 80, // width ng bawat story circle
                      margin: const EdgeInsets.only(left: 8), // spacing sa left side
                      child: Column(
                        children: [
                          // Story circle na may border
                          Stack(
                            // Stack - pwede mag-overlap ang widgets
                            children: [
                              // Circle container para sa profile image
                              Container(
                                width: 68,
                                height: 68,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle, // bilog
                                  // Iba ang border color para sa user stories (purple) at own story (grey)
                                  border: Border.all(
                                    color: isUser ? Colors.grey : const Color(0xFFC13584), // Instagram purple gradient
                                    width: 2, // kapal ng border
                                  ),
                                  image: DecorationImage(
                                    image: NetworkImage(story['image']!), // image URL
                                    fit: BoxFit.cover, // tatakpan ang buong circle
                                  ),
                                ),
                              ),
                              // Plus icon para sa "Your Story" (para mag-add ng story)
                              if (isUser)
                                const Positioned(
                                  bottom: 0, // nasa baba
                                  right: 0, // nasa kanan
                                  child: CircleAvatar(
                                    radius: 12, // laki ng circle
                                    backgroundColor: Colors.blue, // blue background
                                    child: Icon(
                                      Icons.add, // plus icon
                                      size: 16,
                                      color: Colors.white, // white na plus
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 5), // spacing sa pagitan ng circle at text
                          // Username sa ilalim ng story circle
                          Text(
                            story['name']!, // name ng user
                            maxLines: 1, // isang line lang
                            overflow: TextOverflow.ellipsis, // pag mahaba, may "..."
                            style: const TextStyle(fontSize: 12), // laki ng text
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            }

            // POSTS SECTION (index > 0) - mga Instagram posts
            final post = posts[index - 1]; // -1 kasi kasama si stories sa count

            // Bawat post ay Column ng iba't ibang widgets
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start, // left-aligned
              children: [
                // POST HEADER - username at profile picture
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      // Profile picture ng nag-post
                      CircleAvatar(
                        radius: 18, // laki ng profile pic sa post
                        backgroundImage: NetworkImage(post['profileImage']), // image URL
                      ),
                      const SizedBox(width: 10), // spacing
                      // Username
                      Text(
                        post['username'], // username
                        style: const TextStyle(
                          fontWeight: FontWeight.bold, // bold text
                          fontSize: 14,
                        ),
                      ),
                      const Spacer(), // nagpu-push sa right side
                      // Three dots menu para sa post options
                      const Icon(Icons.more_horiz, size: 20),
                    ],
                  ),
                ),

                // POST IMAGE - eto yung mismong larawan
                AspectRatio(
                  aspectRatio: 1, // square image (1:1 ratio)
                  child: Image.network(
                    post['postImage'], // image URL
                    fit: BoxFit.cover, // tatakpan ang buong space
                  ),
                ),

                // ACTION BUTTONS - like, comment, share, save
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      // Like button
                      IconButton(
                        icon: const Icon(Icons.favorite_border, size: 26),
                        onPressed: () {
                          // FUNCTION: mag-like ng post
                          // TODO: implement like functionality
                          print('Liked post');
                        },
                        padding: EdgeInsets.zero, // walang extra padding
                        constraints: const BoxConstraints(), // default constraints
                      ),
                      const SizedBox(width: 16), // spacing

                      // Comment button
                      IconButton(
                        icon: const Icon(Icons.chat_bubble_outline, size: 24),
                        onPressed: () {
                          // FUNCTION: mag-open ng comments section
                          // TODO: implement comments
                          print('Open comments');
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const SizedBox(width: 16),

                      // Share button
                      IconButton(
                        icon: const Icon(Icons.send_outlined, size: 24),
                        onPressed: () {
                          // FUNCTION: i-share ang post
                          // TODO: implement share functionality
                          print('Share post');
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const Spacer(), // mag-push sa right side

                      // Save/Bookmark button
                      IconButton(
                        icon: const Icon(Icons.bookmark_border, size: 24),
                        onPressed: () {
                          // FUNCTION: i-save ang post
                          // TODO: implement save post functionality
                          print('Save post');
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                ),

                // LIKES COUNT
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    '${post['likes']} likes', // number of likes
                    style: const TextStyle(
                      fontWeight: FontWeight.bold, // bold
                      fontSize: 14,
                    ),
                  ),
                ),

                // CAPTION - may username at text
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: RichText(
                    // RichText - para may iba't ibang style sa iisang text
                    text: TextSpan(
                      style: const TextStyle(color: Colors.black, fontSize: 14),
                      children: [
                        // Username (bold)
                        TextSpan(
                          text: '${post['username']} ',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        // Actual caption
                        TextSpan(text: post['caption']),
                      ],
                    ),
                  ),
                ),

                // "View all comments" link
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                  child: Text(
                    'View all comments',
                    style: TextStyle(color: Colors.grey[600], fontSize: 12), // grey color
                  ),
                ),

                // TIME AGO - kung kelan na-post
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: Text(
                    post['timeAgo'],
                    style: TextStyle(color: Colors.grey[600], fontSize: 10), // light grey
                  ),
                ),

                const SizedBox(height: 10), // spacing sa pagitan ng posts
              ],
            );
          },
        ),

        // BOTTOM NAVIGATION BAR - parang sa instagram
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed, // para hindi mag-resize kapag may selected
          showSelectedLabels: false, // itago ang labels kapag selected
          showUnselectedLabels: false, // itago ang labels kapag hindi selected
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.black), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.search, color: Colors.black), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.video_library, color: Colors.black), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined, color: Colors.black), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.person, color: Colors.black), label: ''),
          ],
        ),
      ),
    );
  }
}
