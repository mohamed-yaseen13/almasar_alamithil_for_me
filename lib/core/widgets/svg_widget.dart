import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SvgWidget extends StatelessWidget {
  final double? width, height;
  final Color? color;
  final String svg;
  final BoxFit? fit;
  const SvgWidget({
    this.height,
    this.width,
    this.color,
    required this.svg,
    super.key,
    this.fit,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Builder(
              builder: (context) {
                if(svg.endsWith('svg')){
                  if(svg.contains('http')){
                    return SvgPicture.network(
                      svg,
                      colorFilter: color == null
                          ? null
                          : ColorFilter.mode(color!, BlendMode.srcIn),
                      width: width,
                      height: height,
                      fit: fit ?? BoxFit.fitWidth,
                    );
                  }
                  return SvgPicture.asset(
                    svg,
                    colorFilter: color == null
                        ? null
                        : ColorFilter.mode(color!, BlendMode.srcIn),
                    width: width,
                    height: height,
                    fit: fit ?? BoxFit.fitWidth,
                  );
                }
                if(svg.contains('http')){
                  return CachedNetworkImage(imageUrl: svg,width: width,
                  height: height,fit: fit ?? BoxFit.cover,);
                }
                return Image.asset(svg,width: width,
                  height: height,fit: fit ?? BoxFit.cover,);

              }
            ),
          ],
        ),
      ],
    );
  }
}
