import 'package:flutter/material.dart';
import 'package:orange_valley_caa/services/video_api.dart';
import 'package:orange_valley_caa/pages/models/video.dart';
import 'package:orange_valley_caa/utils/constants.dart';
import 'package:orange_valley_caa/utils/helper.dart';
import 'package:orange_valley_caa/widgets/videos_grid.dart';

// getFakeVideos() est dans helper.dart
class HomePageShowVideoFakes extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    getVideosFromApi().then((value) => print(value.length));

    return Scaffold(
      appBar: AppBar(
        title: Text('Orange Valley CAA'),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Container(
        color: backgroundColor,
        child: VideosGrid(videos: getFakeVideos()),
      ),
    );
  }
}

//getVideosFromApi() est dans video_api.dart

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Video> videos = [];
  @override
  Widget build(BuildContext context) {
    getVideosFromApi().then((value) {
      setState(() {
        videos = value as List<Video>;
      });
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('Orange Valley CAA'),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton(
            icon: Icon(Icons.sort),
            offset: const Offset(0, 100),
            itemBuilder: (context) => [
              const PopupMenuItem(
                child: Text('Sort by ID'),
                value: VideoSort.id,
              ),
              const PopupMenuItem(
                child: Text('Sort by Name'),
                value: VideoSort.name,
              ),
              const PopupMenuItem(
                child: Text('Sort by duration'),
                value: VideoSort.duration,
              )
            ],
          )
        ],
      ),
      body: Container(
        color: backgroundColor,
        child: VideosGrid(videos: videos),
      ),
    );
  }
}

// use FutureBuilder
// class HomePage extends StatelessWidget {
class HomePage3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    getVideosFromApi().then((value) => print(value.length));

    return Scaffold(
      appBar: AppBar(
        title: Text('Orange Valley CAA'),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Container(
        color: backgroundColor,
        child: FutureBuilder(
          future: getVideosFromApi(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text('Error: ${snapshot.error}'),
              );
            } else if (!snapshot.hasData ||
                (snapshot.data as List<Video>).isEmpty) {
              return Center(
                child: Text('No videos available'),
              );
            } else {
              return VideosGrid(videos: snapshot.data as List<Video>);
            }
          },
        ),
      ),
    );
  }
}
