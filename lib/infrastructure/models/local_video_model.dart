import 'package:toktik/domain/entities/videos_post.dart';

class LocalVideoModel {
    String name;
    String caption;
    String videoUrl;
    int likes;
    int views;


    LocalVideoModel({
      required this.name,
      required this.caption,
      required this.videoUrl,
      this.likes = 0,
      this.views = 0,
    });

    factory LocalVideoModel.fromJson(Map<String, dynamic> json) {
        return LocalVideoModel(
            name: json['name'],
            caption: json['caption'],
            videoUrl: json['videoUrl'],
            likes: json['likes'],
            views: json['views'],
        );
    }

      VideoPost toVideoPostEntity() => VideoPost(
            caption: caption,
            videoUrl: videoUrl,
            likes: likes,
            views: views,
        );
    }
