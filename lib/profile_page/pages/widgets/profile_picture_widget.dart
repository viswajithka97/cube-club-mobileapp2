import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/constants.dart';

class ProfilePicWidget extends StatelessWidget {
  final String imageUrl;
  final Color backgroundColor;
  final String firstLetter;
  final double height, width;
  const ProfilePicWidget({
    super.key,
    required this.imageUrl,
    required this.firstLetter,
    this.backgroundColor = primaryColor,
    this.height = 68,
    this.width = 68,
  });

  @override
  Widget build(BuildContext context) {
    return imageUrl == ""
        ? Container(
            height: height,
            width: width,
            decoration:
                BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
            child: Center(
              child: Text(
                firstLetter,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: kblack,
                  fontSize: 20,
                ),
              ),
            ),
          )
        : CachedNetworkImage(
            imageUrl: imageUrl,
            height: height,
            width: width,
            placeholder: (context, url) {
              return Container(
                height: height,
                width: width,
                decoration: BoxDecoration(
                    color: backgroundColor, shape: BoxShape.circle),
                child: Center(
                  child: Text(
                    firstLetter,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: kwhite,
                      fontSize: 20,
                    ),
                  ),
                ),
              );
            },
            errorWidget: (context, url, error) {
              return Container(
                decoration: BoxDecoration(
                  color: backgroundColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    firstLetter,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: kwhite,
                      fontSize: 20,
                    ),
                  ),
                ),
              );
            },
            imageBuilder: (context, imageProvider) {
              return Container(
                decoration: BoxDecoration(
                  color: backgroundColor,
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          );
  }
}
