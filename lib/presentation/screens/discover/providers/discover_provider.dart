import 'package:flutter/material.dart';
import 'package:toktik/domain/entities/videos_post.dart';
import 'package:toktik/infrastructure/models/local_video_model.dart';
import 'package:toktik/shared/data/local_video_post.dart';


class DiscoverProvider extends ChangeNotifier {
  
  bool isLoading = true;
  List<VideoPost> videos = [];

  Future <void> loadNextPage() async {
   
    // await Future.delayed(Duration(seconds: 1));
    if (videos.isNotEmpty) return;

    final List<VideoPost> newVideos = videoPosts.map(
      ( video ) => LocalVideoModel.fromJson(video).toVideoPostEntity()
      ).toList();


    videos.addAll(newVideos);
    isLoading = false;
    notifyListeners();
  }

}