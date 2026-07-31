import 'package:almasar_alamithil/core/helper_function/contact.dart';
import 'package:almasar_alamithil/features/banners/presentation/providers/banners_provider.dart';
import 'package:almasar_alamithil/features/banners/presentation/widgets/fake_banner_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BannerWidget extends StatelessWidget {
  const BannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BannersProvider>();

    if (provider.data == null) {
      return Center(child: CircularProgressIndicator());
    }

    if (provider.data!.isEmpty) {
      return SizedBox();
    }

    return Column(
      children: [
        CarouselSlider(
          items: provider.data!.map((item) {
            return Container(
              width: 1.sw,
              padding: EdgeInsets.symmetric(horizontal: 0.02.sw),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: InkWell(
                  onTap: () {
                    if (item.url != null) {
                      ContactHelper.launchLink(item.url!);
                    } else if (item.carId != null) {
                      context.read<CarDetailsProvider>().goToPage({
                        'car_id': item.carId,
                      });
                    }
                  },
                  child: CachedNetworkImage(
                    imageUrl: item.image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorWidget: (context, url, error) => FakeBannerWidget(),
                  ),
                ),
              ),
            );
          }).toList(),
          options: CarouselOptions(
            height: 0.18.sh,
            viewportFraction: 1.0,
            enlargeCenterPage: false,
            autoPlay: true,
          ),
        ),
      ],
    );
  }
}
