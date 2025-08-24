import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:toktik/domain/entities/videos_post.dart';
import 'package:toktik/helpers/human_readble_num.dart';


class VideoButtons extends StatelessWidget {

    final VideoPost video;

  const VideoButtons({
    super.key,
      required this.video,
    });

    @override
    Widget build(BuildContext context) {
        return Column(
          children: [
            CustomIconButton(value: video.likes, iconData: Icons.favorite, iconColor: Colors.red),
            const SizedBox(height: 20),
            CustomIconButton(value: video.views, iconData: Icons.remove_red_eye),
            const SizedBox(height: 20),
            SpinPerfect(
              infinite: true,
              duration: const Duration(seconds: 5),
              child: CustomIconButton(value:0 , iconData: Icons.play_circle_outlined))
            // Add your widgets here
          ],
        );
    } 


}

class CustomIconButton extends StatelessWidget {
  
    final int value;
    final IconData iconData;
    final Color? color;

  const CustomIconButton({
    super.key, 
      required this.value,
      required this.iconData,
      Color? iconColor,
  }) : color = iconColor ?? Colors.white;  

    @override
      Widget build(BuildContext context) {
        return Column(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(iconData, color: color, size: 30,)
              ),
                if (value > 0)
              Text(HumanFormats.humanReadableNumber(value.toDouble()))
          ]
        );
    }
}