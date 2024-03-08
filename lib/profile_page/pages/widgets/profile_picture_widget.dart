import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/constants.dart';

class ProfilePicWidget extends StatelessWidget {
  final String imageUrl;
  final Color backgroundColor;
  final String firstLetter;
  const ProfilePicWidget({
    super.key,
    required this.imageUrl,
    required this.firstLetter,
    this.backgroundColor = primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return imageUrl == ""
        ? Container(
            height: 68,
            width: 68,
            decoration:
                BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
            child: Text(
              firstLetter,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: kwhite,
                fontSize: 20,
              ),
            ),
          )
        : CachedNetworkImage(
            imageUrl: imageUrl,
            height: 68,
            width: 68,
            placeholder: (context, url) {
              return Container(
                height: 68,
                width: 68,
                decoration: BoxDecoration(
                    color: backgroundColor, shape: BoxShape.circle),
                child: Text(
                  firstLetter,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: kwhite,
                    fontSize: 20,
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
                child: Text(
                  firstLetter,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: kwhite,
                    fontSize: 20,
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
