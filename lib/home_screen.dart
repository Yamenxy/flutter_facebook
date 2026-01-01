import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _circleAction({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey.shade200,
        ),
        child: Icon(icon, size: 20, color: Colors.black87),
      ),
    );
  }

  Widget _topTabIcon({required IconData icon, bool active = false}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: active ? Colors.blue : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Icon(icon, color: active ? Colors.blue : Colors.grey[700]),
      ),
    );
  }

  Widget _composer(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.grey[200],
                backgroundImage:
                    const AssetImage('assets/images/Ellipse 2.png'),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Text(
                    "What's on your mind?",
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.videocam, color: Colors.red, size: 20),
                    const SizedBox(width: 6),
                    Text('Live', style: TextStyle(color: Colors.grey[800])),
                  ],
                ),
              ),
              Container(width: 1, height: 20, color: Colors.grey.shade300),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.photo_library,
                        color: Colors.green, size: 20),
                    const SizedBox(width: 6),
                    Text('Photo', style: TextStyle(color: Colors.grey[800])),
                  ],
                ),
              ),
              Container(width: 1, height: 20, color: Colors.grey.shade300),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.video_call,
                        color: Colors.purple.shade400, size: 20),
                    const SizedBox(width: 6),
                    Text('Room', style: TextStyle(color: Colors.grey[800])),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _storyItem(BuildContext context, String label,
      {String? asset, IconData? icon, bool isCreate = false}) {
    // story tile: use asset if available, else show icon/avatar
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 84,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.shade100,
                  image: asset != null
                      ? DecorationImage(
                          image: AssetImage(asset), fit: BoxFit.cover)
                      : null,
                ),
                child: asset == null
                    ? Center(
                        child: CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.blue.shade50,
                          child: Icon(icon ?? Icons.person,
                              color: Colors.blue, size: 28),
                        ),
                      )
                    : null,
              ),
              if (isCreate)
                Positioned(
                  right: 6,
                  bottom: 6,
                  child: Container(
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: Colors.blue),
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Icon(Icons.add, color: Colors.white, size: 16),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 6),
          SizedBox(
              width: 84,
              child: Text(label,
                  style: TextStyle(fontSize: 12), textAlign: TextAlign.center)),
        ],
      ),
    );
  }

  Widget _postCard(BuildContext context,
      {required String author, required String time, String? postAsset}) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/images/Ellipse 6.png'),
              backgroundColor: Colors.grey[200],
            ),
            title: Text(author, style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(time),
            trailing: Icon(Icons.more_horiz),
          ),
          // Post image / placeholder
          Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
              image: postAsset != null
                  ? DecorationImage(
                      image: AssetImage(postAsset), fit: BoxFit.cover)
                  : null,
            ),
            child: postAsset == null
                ? Center(child: Text(' ', style: TextStyle(color: Colors.grey)))
                : null,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                        icon: Icon(Icons.thumb_up_alt_outlined),
                        onPressed: () {}),
                    IconButton(
                        icon: Icon(Icons.mode_comment_outlined),
                        onPressed: () {}),
                    IconButton(
                        icon: Icon(Icons.send_outlined), onPressed: () {}),
                  ],
                ),
                IconButton(icon: Icon(Icons.bookmark_border), onPressed: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text('Facebook',
            style: TextStyle(
                color: Colors.blue, fontWeight: FontWeight.w700, fontSize: 22)),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: _circleAction(icon: Icons.add, onTap: () {}),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: _circleAction(icon: Icons.search, onTap: () {}),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: _circleAction(icon: Icons.message, onTap: () {}),
          ),
        ],
      ),
      body: Column(
        children: [
          // Top tabs row (Facebook-style)
          Row(
            children: [
              _topTabIcon(icon: Icons.home, active: true),
              _topTabIcon(icon: Icons.ondemand_video),
              _topTabIcon(icon: Icons.storefront),
              _topTabIcon(icon: Icons.group),
              _topTabIcon(icon: Icons.notifications),
              _topTabIcon(icon: Icons.menu),
            ],
          ),
          const Divider(height: 1),

          // Composer
          _composer(context),
          const SizedBox(height: 8),

          Container(height: 8, color: Colors.grey.shade200),

          // Stories
          Container(
            height: 150,
            padding: EdgeInsets.only(left: 12),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _storyItem(context, 'Create a Story',
                    asset: 'assets/images/Ellipse 2.png', isCreate: true),
                _storyItem(context, '', asset: 'assets/images/Rectangle 7.png'),
                _storyItem(context, '', asset: 'assets/images/Rectangle 8.png'),
                _storyItem(context, '',
                    asset: 'assets/images/Rectangle 10.png'),
                _storyItem(context, '', asset: 'assets/images/Rectangle 7.png'),
              ],
            ),
          ),

          // Posts list
          Expanded(
            child: ListView(
              padding: EdgeInsets.only(top: 8),
              children: [
                _postCard(context,
                    author: 'Route',
                    time: '8h',
                    postAsset:
                        'assets/images/wallpaperflare.com_wallpaper.png'),
                _postCard(context,
                    author: 'Route',
                    time: '1d',
                    postAsset: 'assets/images/Rectangle 10.png'),
                _postCard(context,
                    author: 'Route',
                    time: '2d',
                    postAsset: 'assets/images/Rectangle 7.png'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
