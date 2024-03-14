import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';

class ProfilePicWidget extends StatelessWidget {
  const ProfilePicWidget({
    super.key,
    required this.imageUrl,
    required this.firstLetter,
    this.backgroundColor = primaryColor,
    this.height = 68,
    this.width = 68,
  });

  final Color backgroundColor;
  final String firstLetter;
  final String imageUrl;
  final double height, width;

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
                firstLetter.capitalizeFirst!,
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
                    firstLetter.capitalizeFirst!,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: kblack,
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
                    firstLetter.capitalizeFirst!,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: kblack,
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
