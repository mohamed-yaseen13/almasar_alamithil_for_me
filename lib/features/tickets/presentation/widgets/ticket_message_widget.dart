import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:voice_message_package/voice_message_package.dart';
import '../../../../core/Theme/app_theme.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/helper_function/navigation.dart';
import '../../../../core/widgets/img_preview_widget.dart';
import '../../domain/entities/ticket_message_entity.dart';

class TicketMessageWidget extends StatefulWidget {
  const TicketMessageWidget({super.key, required this.messageEntity});
  final TicketMessageEntity messageEntity;
  @override
  State<TicketMessageWidget> createState() => _MessageWidgetState();
}

class _MessageWidgetState extends State<TicketMessageWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: !widget.messageEntity.fromMe()
          ? MainAxisAlignment.start
          : MainAxisAlignment.end,
      children: [
        if (widget.messageEntity.type == 'text')
          Center(
            child: Column(
              crossAxisAlignment: !(widget.messageEntity.fromMe())
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Container(
                  constraints: BoxConstraints(
                    maxWidth: .65.sw,
                    minWidth: .20.sw,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: !(widget.messageEntity.fromMe())
                        ? context.colors.onSurface.withAlpha(20)
                        : context.colors.primary,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: .01.sh,
                      horizontal: .02.sw,
                    ),
                    child: Text(
                      widget.messageEntity.message,
                      style: context.text.bodyMedium!.copyWith(
                        color: !(widget.messageEntity.fromMe())
                            ? context.colors.onSurface
                            : context.colors.onPrimary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        if (widget.messageEntity.type == 'audio')
          SizedBox(
            width: Constants.isTablet ? .50.sw : null,
            child: VoiceMessageView(
              backgroundColor: !(widget.messageEntity.fromMe())
                  ? context.colors.onSurface.withAlpha(20)
                  : context.colors.primary,
              controller: widget.messageEntity.voiceController!,
              innerPadding: 12,
              cornerRadius: 20,
              activeSliderColor: !(widget.messageEntity.fromMe())
                  ? context.colors.primary
                  : context.colors.onPrimary,
              playIcon: Icon(
                Icons.play_arrow,
                color: (widget.messageEntity.fromMe())
                    ? context.colors.primary
                    : context.colors.onPrimary,
                size: Constants.isTablet ? .08.sw : .05.sw,
              ),
              pauseIcon: Icon(
                Icons.pause,
                color: (widget.messageEntity.fromMe())
                    ? context.colors.primary
                    : context.colors.onPrimary,
                size: Constants.isTablet ? .08.sw : .05.sw,
              ),
              refreshIcon: Icon(
                Icons.refresh,
                color: !(widget.messageEntity.fromMe())
                    ? context.colors.primary
                    : context.colors.onPrimary,
                size: Constants.isTablet ? .08.sw : .05.sw,
              ),
              stopDownloadingIcon: Icon(
                Icons.stop,
                color: !(widget.messageEntity.fromMe())
                    ? context.colors.primary
                    : context.colors.onPrimary,
                size: Constants.isTablet ? .08.sw : .05.sw,
              ),
              circlesColor: !(widget.messageEntity.fromMe())
                  ? context.colors.primary
                  : context.colors.onPrimary,
              size: (Constants.isTablet ? .10.sw : 30),
              circlesTextStyle: context.text.bodySmall!.copyWith(
                color: !(widget.messageEntity.fromMe())
                    ? context.colors.onPrimary
                    : context.colors.primary,
              ),
              counterTextStyle: context.text.bodySmall!.copyWith(
                color: !(widget.messageEntity.fromMe())
                    ? context.colors.primary
                    : context.colors.onPrimary,
              ),
            ),
          ),
        if (widget.messageEntity.type == 'image')
          Row(
            mainAxisAlignment: widget.messageEntity.fromMe()
                ? MainAxisAlignment.start
                : MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: () {
                  navP(
                    ImagePreviewWidget(
                      imgPath: widget.messageEntity.isFile
                          ? null
                          : widget.messageEntity.message,
                      img: !widget.messageEntity.isFile
                          ? null
                          : XFile(widget.messageEntity.message),
                      showSendButton: false,
                      isTicket: true,
                    ),
                  );
                },
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: .30.sw,
                    maxHeight: .22.sh,
                  ),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: widget.messageEntity.imageProvider(),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
