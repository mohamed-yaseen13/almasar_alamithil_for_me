import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/Theme/app_theme.dart';
import '../../../../core/helper_function/convert.dart';
import '../../domain/entities/chat_entity.dart';
import '../provider/message_provider.dart';

class ChatsWidget extends StatelessWidget {
  const ChatsWidget({super.key, required this.chatEntity});
  final ChatEntity chatEntity;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Map<String, dynamic> data = {};
        data["order_id"] = chatEntity.orderId;
        Provider.of<MessageProvider>(
          context,
          listen: false,
        ).goToMessagePage(data: data);
      },
      child: Container(
        decoration: BoxDecoration(color: context.colors.surface),
        padding: EdgeInsets.symmetric(vertical: 0.01.sh, horizontal: 0.04.sw),
        margin: EdgeInsets.symmetric(vertical: 0.005.sh),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (chatEntity.user != null) ...[
              Container(
                width: 0.12.sw,
                height: 0.12.sw,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: context.colors.onSurface.withAlpha(20),
                    width: 2,
                  ),
                  image: DecorationImage(
                    image: CachedNetworkImageProvider(chatEntity.user!.image!),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: 0.02.sw),
            ],

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (chatEntity.user != null)
                    Row(
                      children: [
                        Text(
                          chatEntity.user!.name ?? "",
                          style: context.text.bodyMedium,
                        ),
                        Spacer(),
                        Text(
                          getDiffTime(chatEntity.date!),
                          style: context.text.bodyMedium,
                        ),
                      ],
                    ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          chatEntity.lastMessageString(),
                          maxLines: 1,
                          style: context.text.bodyMedium!.copyWith(
                            color: context.colors.onSecondary,
                          ),
                        ),
                      ),
                      if (chatEntity.unReadCount != 0)
                        Container(
                          width: 0.05.sw,
                          height: 0.05.sw,
                          decoration: BoxDecoration(
                            color: context.colors.error,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              "${chatEntity.unReadCount}",
                              style: context.text.bodyMedium!.copyWith(
                                color: context.colors.onError,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 0.02.sw),
          ],
        ),
      ),
    );
  }
}
